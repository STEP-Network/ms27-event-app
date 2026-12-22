import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'daos/agenda_dao.dart';
import 'daos/analytics_dao.dart';
import 'daos/content_dao.dart';
import 'daos/engagement_dao.dart';
import 'daos/inbox_dao.dart';
import 'daos/outbox_dao.dart';
import 'daos/sessions_dao.dart';
import 'daos/social_dao.dart';
import 'tables.dart';

part 'app_database.g.dart';

/// Local cache + personal state. UI reads streams from here; the sync engine and
/// outbox worker keep it in step with the server.
@DriftDatabase(
  tables: [
    Sessions,
    Speakers,
    Tracks,
    Stages,
    Rooms,
    MasterclassAvailabilities,
    AgendaItems,
    Attendees,
    Recommendations,
    Meetings,
    ChatMessages,
    InboxItems,
    Ratings,
    Contacts,
    Leads,
    ContentDocs,
    Kv,
    Outbox,
    SyncState,
    AnalyticsEvents,
  ],
  daos: [SessionsDao, SocialDao, AgendaDao, InboxDao, ContentDao, OutboxDao, AnalyticsDao, EngagementDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _open());

  AppDatabase.inMemory() : super(driftDatabase(name: 'ms27_test', native: const DriftNativeOptions()));

  static QueryExecutor _open() => driftDatabase(
    name: 'ms27',
    native: const DriftNativeOptions(shareAcrossIsolates: true),
  );

  @override
  int get schemaVersion => 8;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 8) await m.addColumn(sessions, sessions.speakerIdsJson);
      if (from < 2) await m.addColumn(masterclassAvailabilities, masterclassAvailabilities.waitlistEnabled);
      if (from < 3) {
        // Analytics rows are disposable: rebuild the table with the batch columns.
        await m.deleteTable('analytics_events');
        await m.createTable(analyticsEvents);
      }
      if (from < 4) {
        // Phase 3b aligns the social tables to the API contract. They are all
        // caches of server state, so rebuilding them is cheaper than migrating.
        for (final name in const ['attendees', 'recommendations', 'meetings', 'chat_messages', 'inbox_items', 'contacts', 'meeting_locations']) {
          await m.deleteTable(name);
        }
        for (final table in <TableInfo<Table, Object?>>[attendees, recommendations, meetings, chatMessages, inboxItems, contacts]) {
          await m.createTable(table);
        }
      }
      if (from < 5) {
        // Phase 4: Q&A flag + materials on sessions; leads become API rows.
        for (final column in <GeneratedColumn<Object>>[sessions.qaEnabled, sessions.slidesUrl, sessions.recordingUrl, sessions.materialsReleasedAt]) {
          await m.addColumn(sessions, column);
        }
        await m.deleteTable('leads');
        await m.createTable(leads);
      }
      if (from < 6) {
        // Sessions carry absolute startsAt / endsAt instead of minutes of the
        // event day. The table is a cache of GET /program: rebuild it and drop
        // the programme's sync cursor so the next sync pulls everything again.
        await m.deleteTable('sessions');
        await m.createTable(sessions);
        await (delete(syncState)..where((t) => t.collection.equals('program'))).go();
      }
      if (from < 7) {
        // Sessions keep the published stage's name instead of the ARB
        // constants. Existing rows have none, so drop the programme cursor
        // too: the next sync pulls the whole programme and fills it in.
        await m.addColumn(sessions, sessions.stageName);
        await (delete(syncState)..where((t) => t.collection.equals('program'))).go();
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  Future<String?> kvGet(String key) async {
    final row = await (select(kv)..where((t) => t.key.equals(key))).getSingleOrNull();
    return row?.value;
  }

  Stream<String?> kvWatch(String key) =>
      (select(kv)..where((t) => t.key.equals(key))).watchSingleOrNull().map((r) => r?.value);

  Future<void> kvSet(String key, String value) =>
      into(kv).insertOnConflictUpdate(KvCompanion.insert(key: key, value: value));

  Future<void> kvDelete(String key) => (delete(kv)..where((t) => t.key.equals(key))).go();

  /// Wipes everything personal (sign-out / reset). Content stays so the next launch
  /// is never blank.
  Future<void> clearPersonalData() => transaction(() async {
    await delete(agendaItems).go();
    await delete(meetings).go();
    await delete(chatMessages).go();
    await delete(inboxItems).go();
    await delete(ratings).go();
    await delete(contacts).go();
    await delete(leads).go();
    await delete(outbox).go();
    await delete(recommendations).go();
    await delete(analyticsEvents).go();
    await delete(kv).go();
  });
}

@Riverpod(keepAlive: true)
AppDatabase appDatabase(Ref ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
}
