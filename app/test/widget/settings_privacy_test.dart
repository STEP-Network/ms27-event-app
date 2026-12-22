import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ms27_app/core/data/apis.dart';
import 'package:ms27_app/core/db/app_database.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/core/outbox/outbox_worker.dart';
import 'package:ms27_app/core/storage/prefs.dart';
import 'package:ms27_app/core/widgets/widgets.dart';
import 'package:ms27_app/features/more/data/notification_prefs_repository.dart';
import 'package:ms27_app/features/more/presentation/settings_notifications.dart';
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
  sharedWithWithdrawTests();
  late _Repo repo;
  late SharedPreferences prefs;

  setUp(() async {
    repo = _Repo();
    when(() => repo.update(any())).thenAnswer((_) async {});
    when(() => repo.answerConsent(at: any(named: 'at')))
        .thenAnswer((_) async {});
    when(() => repo.objectToDirectory(at: any(named: 'at'))).thenAnswer((_) async {});
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
  });

  List<Override> ov(Profile profile) => [
    ...screenOverrides(
      sessions: const [],
      profile: profile,
      session: const AuthSession(accountId: 'a1', email: 'u@example.com'),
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
    for (final key in const ['fieldTitle', 'fieldCompany', 'fieldPhoto', 'fieldWorkType']) {
      expect(rowFor(tester, key).enabled, isTrue, reason: key);
    }

    // One switch since 2026-12-17: her trade was published to every
    // attendee with no way to take it back, and it is not covered by the
    // ticket terms — she typed it into the app. (Interests left 2026-12-22.)
    expect(find.text('Show what I work with'), findsOne);
    expect(rowFor(tester, 'fieldWorkType').value, isTrue, reason: 'shown today, so shown by default');

    await tester.tap(find.descendant(of: find.byKey(const ValueKey('fieldPhoto')), matching: find.byType(MsToggle)));
    await tester.pump();
    final change = verify(() => repo.update(captureAny())).captured.single as Profile Function(Profile);
    expect(change(me).showPhoto, isFalse);
    expect(change(me).showTitle, isTrue, reason: 'one switch at a time');
  });

  // Removed 2026-12-16: "hidden from the list" no longer exists. Being
  // listed under name, company and job title is covered by the ticket terms,
  // so there is no switch to turn off and nothing for the field switches to
  // be disabled by.

  /**
   * The art. 7(3) group that stood here tested withdrawing two consents that
   * are no longer given: the attendee-list switch and the standing
   * "stands may have my details" toggle. Withdrawal still matters, but it
   * now belongs where the consent is given — a stand's request is answered
   * per scan, and an accepted meeting is what releases an address.
   */


  /**
   * "Take me off the attendee list" — art. 21, and the sentence the event's
   * ticket text puts in writing: *"Ønsker du ikke at fremgå af
   * deltagerlisten, kan du skrive til info@mediasummit.io."* The app had no
   * such route at all until 2026-12-17.
   */
  group('the attendee-list objection', () {
    testWidgets('asks before it acts, and a cancel changes nothing', (tester) async {
      await pumpScreen(tester, const SettingsScreen(), overrides: ov(me));
      await tester.scrollUntilVisible(find.byKey(const ValueKey('directoryObject')), 240);
      await tester.tap(find.byKey(const ValueKey('directoryObject')));
      await tester.pumpAndSettle();

      // The sheet says both halves: she goes at once, the sponsors who
      // already hold the list are told by a person, and there is no undo.
      expect(find.text('Take you off the attendee list?'), findsOne);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      verifyNever(() => repo.objectToDirectory(at: any(named: 'at')));
    });

    testWidgets('confirming records the objection', (tester) async {
      await pumpScreen(tester, const SettingsScreen(), overrides: ov(me));
      await tester.scrollUntilVisible(find.byKey(const ValueKey('directoryObject')), 240);
      await tester.tap(find.byKey(const ValueKey('directoryObject')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('directoryObjectConfirm')));
      await tester.pumpAndSettle();
      verify(() => repo.objectToDirectory()).called(1);
    });

    testWidgets('once asked it is a receipt, not a button she can press again', (tester) async {
      await pumpScreen(tester, const SettingsScreen(), overrides: ov(me.copyWith(directoryObjectionAt: DateTime(2026, 12, 18))));
      await tester.scrollUntilVisible(find.text('You asked to be left off the attendee list.'), 240);
      expect(find.byKey(const ValueKey('directoryObject')), findsNothing);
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
      expect(body['fieldVisibility'], {'title': true, 'company': false, 'photo': true, 'workType': true});
    });

    test('being shown the notice queues its own patch, with the moment and the wording', () async {
      await saving.save(me);
      clearInteractions(outbox);

      final at = DateTime(2027, 1, 28, 8, 12);
      await saving.answerConsent(at: at);

      final body =
          verify(
                () => outbox.enqueue(method: 'PATCH', path: '/me', body: captureAny(named: 'body'), tag: 'profile:consent'),
              ).captured.single
              as Map<String, Object?>;
      // No answers any more — the patch exists to record that she was shown
      // the notice, which is what art. 13 leaves behind (2026-12-16).
      expect(body.containsKey('directoryVisible'), isFalse);
      expect(body.containsKey('leadSharingConsent'), isFalse);
      expect(body['consentDecidedAt'], at.toUtc().toIso8601String());
      expect(body['consentVersion'], kConsentVersion);
    });

    // Removed 2026-12-16: "a consent the app was not asked to give is left
    // alone" guarded `leadSharingConsent: null` against overwriting a
    // purchase-time answer. The app no longer sends either field.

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

class _PrefsRepo extends Mock implements NotificationPrefsRepository {}

/// She can take a lead-share back (art. 7(3), 2026-12-22): the row offers the
/// button, the dialog asks, and only a confirmed yes reaches the repository.
void sharedWithWithdrawTests() {
  setUpAll(() => registerFallbackValue(SharedCompany(id: 'x', name: 'x', sharedAt: DateTime.utc(2027))));
  final co = SharedCompany(id: 'co-1', leadId: 'lead-1', name: 'Adform', sharedAt: DateTime.utc(2027, 1, 28, 10));

  testWidgets('Take it back: dialog, cancel does nothing, confirm withdraws', (tester) async {
    final repo = _PrefsRepo();
    when(() => repo.withdrawShare(any())).thenAnswer((_) async {});
    await pumpScreen(
      tester,
      const Scaffold(body: SingleChildScrollView(child: SharedWithSection())),
      overrides: [
        ...screenOverrides(sessions: const [], sharedWith: [co]),
        notificationPrefsRepositoryProvider.overrideWithValue(repo),
      ],
    );
    expect(find.text('Adform'), findsOneWidget);
    await tester.ensureVisible(find.byKey(const ValueKey('withdrawShare-lead-1')));
    await tester.tap(find.byKey(const ValueKey('withdrawShare-lead-1')));
    await tester.pumpAndSettle();
    expect(find.text('Take your yes back?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    verifyNever(() => repo.withdrawShare(any()));

    await tester.tap(find.byKey(const ValueKey('withdrawShare-lead-1')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Yes, take it back'));
    await tester.pumpAndSettle();
    verify(() => repo.withdrawShare(any(that: isA<SharedCompany>().having((c) => c.leadId, 'leadId', 'lead-1')))).called(1);
    expect(find.text('Taken back'), findsOneWidget);
  });
}
