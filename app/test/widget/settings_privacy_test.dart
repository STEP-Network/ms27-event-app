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
    when(() => repo.answerConsent(at: any(named: 'at')))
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
