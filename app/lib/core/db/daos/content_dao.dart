import 'dart:convert';

import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables.dart';

part 'content_dao.g.dart';

/// Keys of the content documents the app caches.
abstract final class ContentKeys {
  static const lists = 'lists';
  static const partnerSlots = 'partner_slots';
  static const partners = 'partners';
  static const kit = 'kit';
  static const practicalInfo = 'practical_info';
  static const appTexts = 'app_texts';
  static const venueMap = 'venue_map';
  static const featureFlags = 'feature_flags';
  static const eventConfig = 'event_config';

  /// The share kit's frame as an editable document. The app reads the frame off
  /// `/share-templates` (where the server projects it next to the copy), but
  /// publishing the document bumps *this* manifest key, so it has to be tracked
  /// or an edited date, venue or placeholder would never reach the device.
  static const shareKitSettings = 'share_kit_settings';

  /// Documents served by `GET /content/:key`, stored under the same key.
  static const serverDocs = [practicalInfo, appTexts, venueMap, featureFlags, eventConfig, shareKitSettings];
}

/// Collections tracked in `sync_state`, keyed like the manifest `versions`.
abstract final class SyncCollections {
  static const program = 'program';
  static const lists = 'lists';
  static const shareTemplates = 'share_templates';

  /// Manifest keys the app pulls, in sync order.
  static const all = [program, lists, shareTemplates, ...ContentKeys.serverDocs];
}

@DriftAccessor(tables: [ContentDocs, SyncState])
class ContentDao extends DatabaseAccessor<AppDatabase> with _$ContentDaoMixin {
  ContentDao(super.db);

  Stream<Map<String, Object?>?> watchDoc(String key) =>
      (select(contentDocs)..where((t) => t.key.equals(key))).watchSingleOrNull().map(
        (r) => r == null ? null : jsonDecode(r.json) as Map<String, Object?>,
      );

  Future<Map<String, Object?>?> getDoc(String key) async {
    final r = await (select(contentDocs)..where((t) => t.key.equals(key))).getSingleOrNull();
    return r == null ? null : jsonDecode(r.json) as Map<String, Object?>;
  }

  Future<void> putDoc(String key, Map<String, Object?> doc, {String? etag, int version = 0}) =>
      into(contentDocs).insertOnConflictUpdate(
        ContentDocsCompanion.insert(
          key: key,
          json: jsonEncode(doc),
          etag: Value(etag),
          version: Value(version),
          updatedAt: Value(DateTime.now()),
        ),
      );

  Future<SyncStateData?> syncStateFor(String collection) =>
      (select(syncState)..where((t) => t.collection.equals(collection))).getSingleOrNull();

  /// `collection → version` for every tracked collection.
  Future<Map<String, int>> syncVersions() async => {for (final r in await select(syncState).get()) r.collection: r.version};

  Future<void> clearSyncState() => delete(syncState).go();

  Future<void> putSyncState(String collection, {String? etag, int? version, DateTime? updatedSince}) =>
      into(syncState).insertOnConflictUpdate(
        SyncStateCompanion.insert(
          collection: collection,
          etag: Value(etag),
          version: Value(version ?? 0),
          updatedSince: Value(updatedSince),
          lastSyncedAt: Value(DateTime.now()),
        ),
      );
}
