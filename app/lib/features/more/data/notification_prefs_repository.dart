import 'dart:convert';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/data/api_providers.dart';
import '../../../core/data/apis.dart';
import '../../../core/data/engagement_apis.dart';
import '../../../core/db/app_database.dart';
import '../../../core/models/models.dart';
import '../../../core/outbox/outbox_worker.dart';
import '../../profile/data/cached_profile_repository.dart';
import '../domain/prefs_diff.dart';

part 'notification_prefs_repository.g.dart';

const _prefsKey = 'notification_prefs';
const _sharedWithKey = 'shared_with';

/// Notification mutes (`GET`/`PUT /me/prefs`, partial) and the GDPR
/// "Shared with" list (`GET /me/shared-with`), both in `kv`. `reminders` is
/// mirrored into the profile so the existing reminders toggle keeps working.
class NotificationPrefsRepository {
  NotificationPrefsRepository(this._db, this._api, this._sharedApi, this._outbox, this._profiles);

  final AppDatabase _db;
  final ProfileApi _api;
  final SharedWithApi _sharedApi;
  final OutboxWorker _outbox;
  final CachedProfileRepository _profiles;

  static Map<String, bool> _decode(String? raw) => raw == null
      ? defaultNotificationPrefs
      : {...defaultNotificationPrefs, for (final e in (jsonDecode(raw) as Map).entries) e.key as String: e.value == true};

  Stream<Map<String, bool>> watch() => _db.kvWatch(_prefsKey).map(_decode);

  Future<Map<String, bool>> current() async => _decode(await _db.kvGet(_prefsKey));

  Future<void> set(String key, {required bool on}) async {
    final before = await current();
    final after = {...before, key: on};
    final diff = prefsDiff(before, after);
    if (diff.isEmpty) return;
    await _db.kvSet(_prefsKey, jsonEncode(after));
    if (key == 'reminders') {
      // The profile owns the reminders toggle (and enqueues the PUT itself).
      await _profiles.update((p) => p.copyWith(remindersOn: on));
      return;
    }
    // `sponsored` travels with the wording she agreed to (2026-12-17). It is
    // the one key here that is a consent rather than a mute, and a consent
    // has to be evidenced against a text: the server stores the moment and
    // the version, refusing any version string it does not know. The other
    // six carry nothing — muting a reminder is not a decision anyone has to
    // account for.
    final body = key == 'sponsored' && on ? {...diff, 'consentVersion': kConsentVersion} : diff;
    await _outbox.enqueue(method: 'PUT', path: '/me/prefs', body: body, tag: 'prefs:save');
  }

  Future<void> refresh() async {
    if (await _db.outboxDao.pendingCountFor('prefs') == 0) {
      await _db.kvSet(_prefsKey, jsonEncode(await _api.fetchPrefs()));
    }
    final shared = await _sharedApi.fetchSharedWith();
    await _db.kvSet(_sharedWithKey, jsonEncode([for (final c in shared) c.toJson()]));
  }

  Stream<List<SharedCompany>> watchSharedWith() => _db.kvWatch(_sharedWithKey).map(
    (raw) => raw == null ? const [] : [for (final j in jsonDecode(raw) as List) SharedCompany.fromJson((j as Map).cast<String, Object?>())],
  );

  /// She takes a yes back (art. 7(3), 2026-12-22): the row leaves her list at
  /// once and the DELETE rides the outbox, so it also works offline. The
  /// stand loses her details in the portal and the CSV when it lands.
  Future<void> withdrawShare(SharedCompany company) async {
    final raw = await _db.kvGet(_sharedWithKey);
    if (raw != null) {
      final kept = [for (final j in jsonDecode(raw) as List) if ((j as Map)['leadId'] != company.leadId) j];
      await _db.kvSet(_sharedWithKey, jsonEncode(kept));
    }
    await _outbox.enqueue(method: 'DELETE', path: '/me/leads/${company.leadId}/consent', tag: 'leadWithdraw:${company.leadId}');
  }
}

@Riverpod(keepAlive: true)
NotificationPrefsRepository notificationPrefsRepository(Ref ref) => NotificationPrefsRepository(
  ref.watch(appDatabaseProvider),
  ref.watch(profileApiProvider),
  ref.watch(sharedWithApiProvider),
  ref.watch(outboxWorkerProvider),
  ref.watch(cachedProfileRepositoryProvider),
);

@Riverpod(keepAlive: true)
Stream<Map<String, bool>> notificationPrefs(Ref ref) => ref.watch(notificationPrefsRepositoryProvider).watch();

@Riverpod(keepAlive: true)
Stream<List<SharedCompany>> sharedWith(Ref ref) => ref.watch(notificationPrefsRepositoryProvider).watchSharedWith();
