import 'package:drift/native.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ms27_app/core/data/apis.dart';
import 'package:ms27_app/core/db/app_database.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/core/outbox/outbox_worker.dart';
import 'package:ms27_app/core/storage/prefs.dart';
import 'package:ms27_app/core/widgets/widgets.dart';
import 'package:ms27_app/features/more/presentation/settings_screen.dart';
import 'package:ms27_app/features/profile/data/cached_profile_repository.dart';
import 'package:ms27_app/features/profile/domain/profile_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart' show Override;
import 'package:shared_preferences/shared_preferences.dart';

import '../support/pump_app.dart';

class _Repo extends Mock implements ProfileRepository {}

class _Outbox extends Mock implements OutboxWorker {}

/// The API is never reached: these cases only exercise the local save and the
/// outbox row it queues.
class _Api extends Mock implements ProfileApi {}

void main() {
  late _Repo repo;
  late SharedPreferences prefs;

  setUp(() async {
    repo = _Repo();
    when(() => repo.update(any())).thenAnswer((_) async {});
    when(() => repo.answerConsent(directoryVisible: any(named: 'directoryVisible'), leadSharing: any(named: 'leadSharing'), at: any(named: 'at')))
        .thenAnswer((_) async {});
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
  });

  List<Override> ov(Profile profile, {String? leadConsentSource = 'app'}) => [
    ...screenOverrides(
      sessions: const [],
      profile: profile,
      session: AuthSession(accountId: 'a1', email: 'u@example.com', leadConsentSource: leadConsentSource),
    ),
    profileRepositoryProvider.overrideWithValue(repo),
    prefsProvider.overrideWithValue(prefs),
  ];

  const me = Profile(name: 'Ulrik Kristensen', company: 'STEP Network', onboarded: true);

  MsToggleRow rowFor(WidgetTester tester, String key) => tester.widget<MsToggleRow>(find.byKey(ValueKey(key)));

  testWidgets('listed: the three field switches are live and reflect the profile', (tester) async {
    await pumpScreen(tester, const SettingsScreen(), overrides: ov(me.copyWith(showCompany: false)));

    expect(find.text('Show my job title'), findsOne);
    expect(find.text('Show my company'), findsOne);
    expect(find.text('Show my photo'), findsOne);
    expect(find.text('You are hidden from the attendee list, so these make no difference until you switch it back on.'), findsNothing);

    expect(rowFor(tester, 'fieldTitle').value, isTrue);
    expect(rowFor(tester, 'fieldCompany').value, isFalse);
    for (final key in const ['fieldTitle', 'fieldCompany', 'fieldPhoto']) {
      expect(rowFor(tester, key).enabled, isTrue, reason: key);
    }

    await tester.tap(find.descendant(of: find.byKey(const ValueKey('fieldPhoto')), matching: find.byType(MsToggle)));
    await tester.pump();
    final change = verify(() => repo.update(captureAny())).captured.single as Profile Function(Profile);
    expect(change(me).showPhoto, isFalse);
    expect(change(me).showTitle, isTrue, reason: 'one switch at a time');
  });

  testWidgets('hidden from the list: the field switches are disabled and explained', (tester) async {
    await pumpScreen(tester, const SettingsScreen(), overrides: ov(me.copyWith(visible: false)));

    expect(find.text('You are hidden from the attendee list, so these make no difference until you switch it back on.'), findsOne);
    for (final key in const ['fieldTitle', 'fieldCompany', 'fieldPhoto']) {
      expect(rowFor(tester, key).enabled, isFalse, reason: key);
    }

    await tester.tap(find.descendant(of: find.byKey(const ValueKey('fieldTitle')), matching: find.byType(MsToggle)));
    await tester.pump();
    verifyNever(() => repo.update(any()));
  });

  group('withdrawing a consent is as easy as giving it (art. 7(3))', () {
    testWidgets('the attendee-list switch records a decision, not just a setting', (tester) async {
      await pumpScreen(tester, const SettingsScreen(), overrides: ov(me));

      await tester.tap(find.descendant(of: find.byKey(const ValueKey('visible')), matching: find.byType(MsToggle)));
      await tester.pump();

      verify(() => repo.answerConsent(directoryVisible: false)).called(1);
      verifyNever(() => repo.update(any()));
    });

    testWidgets('lead sharing can be switched off here, and the note says what that does not undo', (tester) async {
      await pumpScreen(tester, const SettingsScreen(), overrides: ov(me.copyWith(leadSharingConsent: true)));

      expect(rowFor(tester, 'leadSharing').value, isTrue);
      expect(rowFor(tester, 'leadSharing').enabled, isTrue);
      expect(find.textContaining('it does not take back what a stand already has'), findsOne);

      await tester.tap(find.descendant(of: find.byKey(const ValueKey('leadSharing')), matching: find.byType(MsToggle)));
      await tester.pump();
      verify(() => repo.answerConsent(directoryVisible: true, leadSharing: false)).called(1);
    });

    testWidgets('an answer given at ticket purchase is shown, not editable', (tester) async {
      await pumpScreen(
        tester,
        const SettingsScreen(),
        overrides: ov(me.copyWith(leadSharingConsent: null), leadConsentSource: 'ticket'),
      );

      expect(rowFor(tester, 'leadSharing').enabled, isFalse);
      expect(find.textContaining('You answered this when you bought your ticket'), findsOne);

      await tester.tap(find.descendant(of: find.byKey(const ValueKey('leadSharing')), matching: find.byType(MsToggle)));
      await tester.pump();
      verifyNever(() => repo.answerConsent(directoryVisible: any(named: 'directoryVisible'), leadSharing: any(named: 'leadSharing'), at: any(named: 'at')));
    });

    testWidgets('"not asked" reads as not asked, never as a refusal', (tester) async {
      await pumpScreen(
        tester,
        const SettingsScreen(),
        overrides: ov(me.copyWith(leadSharingConsent: null), leadConsentSource: 'unanswered'),
      );

      expect(rowFor(tester, 'leadSharing').value, isFalse, reason: 'nothing is shared until an answer exists');
      expect(find.text('You have not answered this yet.'), findsOne);
    });
  });

  group('the patch payload', () {
    late AppDatabase db;
    late _Outbox outbox;
    late CachedProfileRepository saving;

    setUp(() {
      db = AppDatabase(NativeDatabase.memory());
      outbox = _Outbox();
      when(
        () => outbox.enqueue(
          method: any(named: 'method'),
          path: any(named: 'path'),
          body: any(named: 'body'),
          tag: any(named: 'tag'),
        ),
      ).thenAnswer((_) async => 'row-1');
      saving = CachedProfileRepository(db, _Api(), outbox);
    });
    tearDown(() => db.close());

    test('a field switch queues PATCH /me with the whole fieldVisibility map', () async {
      await saving.save(me);
      clearInteractions(outbox);

      await saving.save(me.copyWith(showCompany: false));

      final body =
          verify(
                () => outbox.enqueue(method: 'PATCH', path: '/me', body: captureAny(named: 'body'), tag: 'profile:save'),
              ).captured.single
              as Map<String, Object?>;
      expect(body['fieldVisibility'], {'title': true, 'company': false, 'photo': true});
      expect(body['directoryVisible'], isTrue, reason: 'the directory toggle is untouched');
    });

    test('answering the consent queues its own patch, with the moment and the wording', () async {
      await saving.save(me);
      clearInteractions(outbox);

      final at = DateTime(2027, 1, 28, 8, 12);
      await saving.answerConsent(directoryVisible: true, leadSharing: false, at: at);

      final body =
          verify(
                () => outbox.enqueue(method: 'PATCH', path: '/me', body: captureAny(named: 'body'), tag: 'profile:consent'),
              ).captured.single
              as Map<String, Object?>;
      expect(body['directoryVisible'], isTrue);
      expect(body['leadSharingConsent'], isFalse, reason: 'a recorded no, not an absent key');
      expect(body['consentDecidedAt'], at.toUtc().toIso8601String());
      expect(body['consentVersion'], kConsentVersion);
    });

    test('a consent the app was not asked to give is left alone', () async {
      await saving.save(me.copyWith(leadSharingConsent: true));
      clearInteractions(outbox);

      await saving.answerConsent(directoryVisible: false);

      final body =
          verify(
                () => outbox.enqueue(method: 'PATCH', path: '/me', body: captureAny(named: 'body'), tag: 'profile:consent'),
              ).captured.single
              as Map<String, Object?>;
      expect(body.containsKey('leadSharingConsent'), isFalse, reason: 'null must not overwrite a purchase-time answer');
      expect((await saving.current()).leadSharingConsent, isTrue);
    });

    test('nothing is queued when no patched field changed', () async {
      await saving.save(me);
      clearInteractions(outbox);
      await saving.save(me.copyWith(kitLanguage: 'da'));
      verifyNever(
        () => outbox.enqueue(method: any(named: 'method'), path: any(named: 'path'), body: any(named: 'body'), tag: 'profile:save'),
      );
    });
  });
}
