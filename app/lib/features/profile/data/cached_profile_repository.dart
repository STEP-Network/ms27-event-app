import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/data/api_providers.dart';
import '../../../core/data/apis.dart';
import '../../../core/db/app_database.dart';
import '../../../core/models/models.dart';
import '../../../core/outbox/outbox_worker.dart';
import '../../../core/storage/secure_storage.dart';
import '../domain/profile_repository.dart';

part 'cached_profile_repository.g.dart';

const _kvKey = 'profile';
const sessionKvKey = 'auth_session';

/// The wording the notice screen shows. Bump it when the texts change in a
/// way that alters WHAT SHE IS TOLD, and add the new value to
/// `CONSENT_VERSIONS` in the portal, which refuses anything it does not know
/// rather than storing free text.
///
/// The router gate compares this value with the one stored on the profile
/// (`AppGate.consentAnswered`), so a bump really does show the notice again —
/// to everybody, not only to accounts created after it. Until 2026-12-17 the
/// gate asked only whether a timestamp existed, which made the text
/// unchangeable in practice.
///
/// `2026-12-c` is the notice of 2026-12-17: five statements, written against
/// the event's own ticket text. It adds the right to ask to be left off the
/// attendee list, says that her photo, trade and interests are on her card
/// because she put them there, names partner messages as a separate yes, and
/// mentions the cameras on the day.
///
/// `2026-12-b` is the notice of 2026-12-16 — four statements where there
/// were two questions, and an email address that no longer leaves on a scan.
const kConsentVersion = '2026-12-c';

/// Profile and preferences in the `kv` table, synced through the outbox: profile
/// fields → `PATCH /me` (tag `profile:save`), reminders → `PUT /me/prefs`
/// (`prefs:save`), finishing setup → `POST /me/onboarding/complete`
/// (`profile:onboarding`).
class CachedProfileRepository implements ProfileRepository {
  CachedProfileRepository(this._db, this._api, this._outbox, {this.token});

  final AppDatabase _db;
  final ProfileApi _api;
  final OutboxWorker _outbox;

  /// The bearer token, read at the moment a `GET /me` response is applied.
  /// Null in tests that do not care; see [applyServer].
  final Future<String?> Function()? token;

  static Profile _decode(String? raw) =>
      raw == null ? const Profile() : Profile.fromJson(jsonDecode(raw) as Map<String, Object?>);

  @override
  Stream<Profile> watch() => _db.kvWatch(_kvKey).map(_decode);

  @override
  Future<Profile> current() async => _decode(await _db.kvGet(_kvKey));

  @override
  Future<void> save(Profile profile) async {
    final before = await current();
    await _db.kvSet(_kvKey, jsonEncode(profile.toJson()));
    if (!profile.samePatchAs(before)) {
      await _outbox.enqueue(method: 'PATCH', path: '/me', body: profile.toPatchBody(), tag: 'profile:save');
    }
    if (profile.remindersOn != before.remindersOn) {
      await _outbox.enqueue(method: 'PUT', path: '/me/prefs', body: {'reminders': profile.remindersOn}, tag: 'prefs:save');
    }
    if (profile.onboarded && !before.onboarded) {
      await _outbox.enqueue(method: 'POST', path: '/me/onboarding/complete', tag: 'profile:onboarding');
    }
  }

  @override
  Future<void> update(Profile Function(Profile) change) async => save(change(await current()));

  @override
  /// Records that she has been shown the data notice (2026-12-16).
  ///
  /// It used to carry two answers. It carries none: the ticket terms settle
  /// the attendee list, and sharing an address with a stand is decided when
  /// a stand asks. What is left is art. 13 — being told — and the stamp is
  /// the evidence that she was.
  @override
  Future<void> answerConsent({DateTime? at}) async {
    final before = await current();
    final decidedAt = at ?? DateTime.now();
    await _db.kvSet(_kvKey, jsonEncode(before.copyWith(consentAnsweredAt: decidedAt, consentVersion: kConsentVersion).toJson()));
    // Always enqueued, even on a second pass: this is the moment she was
    // told, and the record of it is the point. The server clamps the
    // timestamp and keeps the wording version it knows.
    await _outbox.enqueue(
      method: 'PATCH',
      path: '/me',
      body: {
        'consentDecidedAt': decidedAt.toUtc().toIso8601String(),
        'consentVersion': kConsentVersion,
      },
      tag: 'profile:consent',
    );
  }

  /// "I do not want to be on the attendee list" (art. 21).
  ///
  /// The list itself is not hers to decline — the ticket terms cover name,
  /// company and job title, and there is no opt-in. What art. 21 gives her,
  /// and what the event's ticket text promises in writing, is the right to
  /// object afterwards. The server takes her out at once and leaves the
  /// objection open until an organiser has told the sponsors who already
  /// hold the list; that second half is a person picking up a phone.
  ///
  /// One way on purpose. An objection withdrawn by the same tap that made it
  /// would leave those sponsors with a correction nobody asked for.
  ///
  /// Enqueued like everything else, so it survives a flat signal in a
  /// basement — and the local flag moves straight away, because she has
  /// decided whether or not the request has left the phone yet.
  @override
  Future<void> objectToDirectory({DateTime? at}) async {
    final before = await current();
    if (before.directoryObjectionAt != null) return;
    final decidedAt = at ?? DateTime.now();
    await _db.kvSet(_kvKey, jsonEncode(before.copyWith(directoryObjectionAt: decidedAt, visible: false).toJson()));
    await _outbox.enqueue(method: 'POST', path: '/me/directory-objection', tag: 'profile:directory-objection');
  }

  @override
  Future<void> refresh() async {
    final me = await _api.fetchMe();
    await applyServer(me);
  }

  @override
  Future<void> uploadPhoto(Uint8List jpegBytes) async {
    final before = await current();
    final dir = await getApplicationSupportDirectory();
    final local = File('${dir.path}/profile_photo_${DateTime.now().millisecondsSinceEpoch}.jpg');
    await local.writeAsBytes(jpegBytes, flush: true);
    await _db.kvSet(_kvKey, jsonEncode(before.copyWith(photoUrl: local.uri.toString()).toJson()));
    try {
      final url = await _api.uploadPhoto(jpegBytes);
      final now = await current();
      await _db.kvSet(_kvKey, jsonEncode(now.copyWith(photoUrl: url).toJson()));
    } catch (_) {
      final now = await current();
      await _db.kvSet(_kvKey, jsonEncode(now.copyWith(photoUrl: before.photoUrl).toJson()));
      rethrow;
    }
  }

  @override
  Future<void> removePhoto() async {
    final now = await current();
    if (now.photoUrl == null) return;
    await _db.kvSet(_kvKey, jsonEncode(now.copyWith(photoUrl: null).toJson()));
    await _outbox.enqueue(method: 'DELETE', path: '/me/photo', tag: 'profile:photo');
  }

  /// Merges a `GET /me` snapshot: the ticket and session always update; profile
  /// fields only when nothing local is still waiting in the outbox.
  ///
  /// Nothing is applied once the token is gone. A `GET /me` already in flight
  /// when somebody signs out used to land afterwards and write the session
  /// back into `kv`, which put the app straight back inside with a session it
  /// no longer had a token for — a flicker in ordinary use, and on a shared
  /// phone the next person briefly seeing the last one's name (2026-12-14).
  Future<void> applyServer(MeSnapshot me) async {
    if (token != null && await token!() == null) return;
    final local = await current();
    final pending = await _db.outboxDao.pendingCountFor('profile') + await _db.outboxDao.pendingCountFor('prefs');
    final merged = pending > 0
        ? local.copyWith(onboarded: local.onboarded || me.profile.onboarded)
        : me.profile.copyWith(
            kitLanguage: local.kitLanguage,
            onboarded: local.onboarded || me.profile.onboarded,
            // An answer given on this device stands even if the patch has not
            // landed yet; the server's copy only ever adds one.
            consentAnsweredAt: me.profile.consentAnsweredAt ?? local.consentAnsweredAt,
            consentVersion: me.profile.consentVersion ?? local.consentVersion,
          );
    await _db.kvSet(_kvKey, jsonEncode(merged.toJson()));
    await _db.kvSet(sessionKvKey, jsonEncode(me.session.toJson()));
  }
}

@Riverpod(keepAlive: true)
CachedProfileRepository cachedProfileRepository(Ref ref) => CachedProfileRepository(
  ref.watch(appDatabaseProvider),
  ref.watch(profileApiProvider),
  ref.watch(outboxWorkerProvider),
  token: ref.watch(secureStoreProvider).readToken,
);

@Riverpod(keepAlive: true)
ProfileRepository profileRepository(Ref ref) => ref.watch(cachedProfileRepositoryProvider);

@Riverpod(keepAlive: true)
Stream<Profile> profile(Ref ref) => ref.watch(profileRepositoryProvider).watch();

@riverpod
Set<String> myInterests(Ref ref) => (ref.watch(profileProvider).value ?? const Profile()).interests.toSet();
