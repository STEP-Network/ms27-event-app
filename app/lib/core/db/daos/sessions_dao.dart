import 'dart:convert';

import 'package:drift/drift.dart';

import '../../models/models.dart';
import '../app_database.dart';
import '../tables.dart';

part 'sessions_dao.g.dart';

@DriftAccessor(tables: [Sessions, MasterclassAvailabilities, Stages, Speakers])
class SessionsDao extends DatabaseAccessor<AppDatabase> with _$SessionsDaoMixin {
  SessionsDao(super.db);

  Stream<List<Session>> watchAll() =>
      (select(sessions)..orderBy([(t) => OrderingTerm.asc(t.startsAt), (t) => OrderingTerm.asc(t.id)]))
          .watch()
          .map((rows) => rows.map(_toModel).toList());

  Future<Session?> getById(String id) async {
    final row = await (select(sessions)..where((t) => t.id.equals(id))).getSingleOrNull();
    return row == null ? null : _toModel(row);
  }

  Stream<Session?> watchById(String id) =>
      (select(sessions)..where((t) => t.id.equals(id))).watchSingleOrNull().map((r) => r == null ? null : _toModel(r));

  Future<void> upsertAll(List<Session> items) => batch((b) {
    b.insertAllOnConflictUpdate(sessions, items.map(_toCompanion).toList());
  });

  Future<void> replaceAll(List<Session> items) => transaction(() async {
    await delete(sessions).go();
    await upsertAll(items);
  });

  Future<void> deleteByIds(List<String> ids) => (delete(sessions)..where((t) => t.id.isIn(ids))).go();

  Future<void> replaceStages(List<StageInfo> items) => transaction(() async {
    await delete(stages).go();
    await batch((b) {
      b.insertAll(stages, [for (final s in items) StagesCompanion.insert(id: s.id, name: s.name, kind: s.kind)]);
    });
    await db.kvSet('stage_meta', jsonEncode([for (final s in items) s.toJson()]));
  });

  Future<List<StageInfo>> getStages() async {
    final raw = await db.kvGet('stage_meta');
    if (raw == null) return const [];
    return [for (final j in jsonDecode(raw) as List) StageInfo.fromJson(j as Map<String, Object?>)];
  }

  Future<void> replaceSpeakers(List<SpeakerInfo> items) => transaction(() async {
    await delete(speakers).go();
    await batch((b) {
      b.insertAll(speakers, [
        for (final s in items)
          SpeakersCompanion.insert(id: s.id, name: s.name, title: Value(s.title), company: Value(s.company), photoUrl: Value(s.photoUrl), bio: Value(s.bio)),
      ]);
    });
  });

  Future<List<SpeakerInfo>> getSpeakers() async => [
    for (final r in await select(speakers).get()) SpeakerInfo(id: r.id, name: r.name, title: r.title, company: r.company, photoUrl: r.photoUrl, bio: r.bio),
  ];

  /// Keyed by speaker id — the person screen's speaker view (2026-12-22).
  Stream<Map<String, SpeakerInfo>> watchSpeakers() => select(speakers).watch().map(
    (rows) => {for (final r in rows) r.id: SpeakerInfo(id: r.id, name: r.name, title: r.title, company: r.company, photoUrl: r.photoUrl, bio: r.bio)},
  );

  Stream<Map<String, MasterclassAvailability>> watchAvailability() =>
      select(masterclassAvailabilities).watch().map(
        (rows) => {
          for (final r in rows)
            r.sessionId: MasterclassAvailability(
              sessionId: r.sessionId,
              capacity: r.capacity,
              bookedByOthers: r.bookedByOthers,
              waitlistCount: r.waitlistCount,
              waitlistEnabled: r.waitlistEnabled,
            ),
        },
      );

  Future<void> upsertAvailability(List<MasterclassAvailability> items) => batch((b) {
    b.insertAllOnConflictUpdate(masterclassAvailabilities, [
      for (final a in items)
        MasterclassAvailabilitiesCompanion.insert(
          sessionId: a.sessionId,
          capacity: a.capacity,
          bookedByOthers: a.bookedByOthers,
          waitlistCount: Value(a.waitlistCount),
          waitlistEnabled: Value(a.waitlistEnabled),
          updatedAt: Value(DateTime.now()),
        ),
    ]);
  });

  static Session _toModel(SessionRow r) => Session(
    id: r.id,
    kind: SessionKind.values.firstWhere((k) => k.name == r.kind, orElse: () => SessionKind.info),
    title: r.title,
    who: r.who,
    startsAt: r.startsAt.toUtc(),
    endsAt: r.endsAt.toUtc(),
    loc: r.loc,
    interests: (jsonDecode(r.interestsJson) as List).cast<String>(),
    speakerIds: (jsonDecode(r.speakerIdsJson) as List).cast<String>(),
    description: r.description,
    track: r.track,
    room: r.room,
    stageName: r.stageName,
    capacity: r.capacity,
    baseBooked: r.baseBooked,
    poll: r.pollJson == null ? null : Poll.fromJson(jsonDecode(r.pollJson!) as Map<String, Object?>),
    qaEnabled: r.qaEnabled,
    slidesUrl: r.slidesUrl,
    recordingUrl: r.recordingUrl,
    materialsReleasedAt: r.materialsReleasedAt,
    version: r.version,
    updatedAt: r.updatedAt,
  );

  static SessionsCompanion _toCompanion(Session s) => SessionsCompanion.insert(
    id: s.id,
    kind: s.kind.name,
    title: s.title,
    who: s.who,
    startsAt: s.startsAt,
    endsAt: s.endsAt,
    loc: s.loc,
    interestsJson: Value(jsonEncode(s.interests)),
    speakerIdsJson: Value(jsonEncode(s.speakerIds)),
    description: Value(s.description),
    track: Value(s.track),
    room: Value(s.room),
    stageName: Value(s.stageName),
    capacity: Value(s.capacity),
    baseBooked: Value(s.baseBooked),
    pollJson: Value(s.poll == null ? null : jsonEncode(s.poll!.toJson())),
    qaEnabled: Value(s.qaEnabled),
    slidesUrl: Value(s.slidesUrl),
    recordingUrl: Value(s.recordingUrl),
    materialsReleasedAt: Value(s.materialsReleasedAt),
    version: Value(s.version),
    updatedAt: Value(s.updatedAt ?? DateTime.now()),
  );
}
