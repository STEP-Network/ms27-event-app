import 'dart:convert';

import 'package:drift/drift.dart';

import '../../models/models.dart';
import '../app_database.dart';
import '../tables.dart';

part 'social_dao.g.dart';

/// Directory people, meetings, chat, contacts and recommendations.
@DriftAccessor(tables: [Attendees, Meetings, ChatMessages, Contacts, Recommendations])
class SocialDao extends DatabaseAccessor<AppDatabase> with _$SocialDaoMixin {
  SocialDao(super.db);

  // ---- people ----

  Stream<List<Person>> watchPeople() => (select(attendees)..orderBy([(t) => OrderingTerm.asc(t.name)])).watch().map((rows) => rows.map(_person).toList());

  Future<Person?> getPerson(String id) async {
    final r = await (select(attendees)..where((t) => t.id.equals(id))).getSingleOrNull();
    return r == null ? null : _person(r);
  }

  Future<void> upsertPeople(List<Person> people) => batch((b) {
    b.insertAllOnConflictUpdate(attendees, people.map(_personCompanion).toList());
  });

  /// Replaces the directory but keeps people referenced by a meeting or contact
  /// (their profile may have gone hidden; the card must still render).
  Future<void> replaceDirectory(List<Person> people) => transaction(() async {
    final keep = {
      ...people.map((p) => p.id),
      for (final m in await select(meetings).get()) m.personId,
      for (final c in await select(contacts).get()) c.personId,
    };
    await (delete(attendees)..where((t) => t.id.isNotIn(keep.toList()))).go();
    await upsertPeople(people);
  });

  /// Everything this device holds about one person, gone (2026-12-14).
  ///
  /// What a block means is "no contact", and on the device that has to include
  /// the traces: the directory row, the meetings (the server cancels them too),
  /// the chat thread, the contact card and any recommendation. Leaving the
  /// chat behind would mean blocking somebody and still reading them.
  ///
  /// Called before the `POST /me/blocks` leaves the outbox, so the person
  /// disappears from the attendee list at once rather than on the next sync.
  Future<void> forgetPerson(String id) => transaction(() async {
    await (delete(chatMessages)..where((t) => t.meetingId.isInQuery(selectOnly(meetings)
      ..addColumns([meetings.id])
      ..where(meetings.personId.equals(id))))).go();
    await (delete(meetings)..where((t) => t.personId.equals(id))).go();
    await (delete(contacts)..where((t) => t.personId.equals(id))).go();
    await (delete(recommendations)..where((t) => t.personId.equals(id))).go();
    await (delete(attendees)..where((t) => t.id.equals(id))).go();
  });

  static Person _person(AttendeeRow r) => Person(
    id: r.id,
    name: r.name,
    role: r.role,
    group: r.groupId,
    colorHex: r.colorHex,
    interests: (jsonDecode(r.interestsJson) as List).cast<String>(),
    busyMinutes: (jsonDecode(r.busyJson) as List).cast<int>(),
    photoUrl: r.photoUrl,
    title: r.title,
    company: r.company,
    email: r.email,
  );

  static AttendeesCompanion _personCompanion(Person p) => AttendeesCompanion.insert(
    id: p.id,
    name: p.name,
    role: p.role,
    groupId: p.group,
    colorHex: p.colorHex,
    interestsJson: Value(jsonEncode(p.interests)),
    busyJson: Value(jsonEncode(p.busyMinutes)),
    photoUrl: Value(p.photoUrl),
    title: Value(p.title),
    company: Value(p.company),
    email: Value(p.email),
  );

  // ---- recommendations ----

  Stream<List<Recommendation>> watchRecommendations() =>
      (select(recommendations)..orderBy([(t) => OrderingTerm.asc(t.rank)])).watch().map(
        (rows) => [
          for (final r in rows)
            Recommendation(personId: r.personId, sharedInterests: (jsonDecode(r.reasonJson) as List).cast<String>(), score: r.score),
        ],
      );

  Future<void> replaceRecommendations(List<Recommendation> items) => transaction(() async {
    await delete(recommendations).go();
    await batch((b) {
      b.insertAll(recommendations, [
        for (final (i, r) in items.indexed)
          RecommendationsCompanion.insert(personId: r.personId, reasonJson: Value(jsonEncode(r.sharedInterests)), score: Value(r.score), rank: i),
      ]);
    });
  });

  // ---- meetings ----

  Stream<List<Meeting>> watchMeetings() =>
      (select(meetings)..orderBy([(t) => OrderingTerm.asc(t.startMin)])).watch().map((rows) => rows.map(_meeting).toList());

  Future<Meeting?> getMeeting(String id) async {
    final r = await (select(meetings)..where((t) => t.id.equals(id))).getSingleOrNull();
    return r == null ? null : _meeting(r);
  }

  Future<void> upsertMeeting(Meeting m) => into(meetings).insertOnConflictUpdate(_meetingCompanion(m));

  Future<void> upsertMeetings(List<Meeting> items) => batch((b) {
    b.insertAllOnConflictUpdate(meetings, items.map(_meetingCompanion).toList());
  });

  Future<void> deleteMeeting(String id) => (delete(meetings)..where((t) => t.id.equals(id))).go();

  /// Replaces server meetings but keeps rows still pending locally.
  Future<void> replaceMeetings(List<Meeting> server) => transaction(() async {
    await (delete(meetings)..where((t) => t.pending.equals(false))).go();
    final pendingIds = {for (final r in await select(meetings).get()) r.id};
    await upsertMeetings([for (final m in server) if (!pendingIds.contains(m.id)) m]);
  });

  static Meeting _meeting(MeetingRow r) => Meeting(
    id: r.id,
    personId: r.personId,
    direction: r.direction == 'in' ? MeetingDirection.incoming : MeetingDirection.outgoing,
    status: MeetingStatus.values.firstWhere((s) => s.name == r.status, orElse: () => MeetingStatus.pending),
    startMin: r.startMin,
    location: r.location,
    locationId: r.locationId,
    note: r.note,
    tableNo: r.tableNo,
    durationMin: r.durationMin,
    unreadCount: r.unreadCount,
    pending: r.pending,
  );

  static MeetingsCompanion _meetingCompanion(Meeting m) => MeetingsCompanion.insert(
    id: m.id,
    personId: m.personId,
    direction: m.direction == MeetingDirection.incoming ? 'in' : 'out',
    status: m.status.name,
    startMin: m.startMin,
    location: m.location,
    locationId: Value(m.locationId),
    note: Value(m.note),
    tableNo: Value(m.tableNo),
    durationMin: Value(m.durationMin),
    unreadCount: Value(m.unreadCount),
    pending: Value(m.pending),
    updatedAt: Value(DateTime.now()),
  );

  // ---- chat ----

  Stream<List<ChatMessage>> watchMessages(String meetingId) =>
      (select(chatMessages)
            ..where((t) => t.meetingId.equals(meetingId))
            ..orderBy([(t) => OrderingTerm.asc(t.sentAt)]))
          .watch()
          .map((rows) => rows.map(_message).toList());

  Future<List<ChatMessage>> getMessages(String meetingId) async =>
      [for (final r in await (select(chatMessages)..where((t) => t.meetingId.equals(meetingId))..orderBy([(t) => OrderingTerm.asc(t.sentAt)])).get()) _message(r)];

  Future<void> upsertMessages(List<ChatMessage> items) => batch((b) {
    b.insertAllOnConflictUpdate(chatMessages, items.map(_messageCompanion).toList());
  });

  Future<void> deleteMessage(String id) => (delete(chatMessages)..where((t) => t.id.equals(id))).go();

  static ChatMessage _message(ChatMessageRow r) => ChatMessage(
    id: r.id,
    meetingId: r.meetingId,
    fromMe: r.fromMe,
    body: r.body,
    kind: r.kind,
    createdAt: r.sentAt,
    readAt: r.readAt,
    pending: r.pending,
  );

  static ChatMessagesCompanion _messageCompanion(ChatMessage m) => ChatMessagesCompanion.insert(
    id: m.id,
    meetingId: m.meetingId,
    fromMe: m.fromMe,
    kind: Value(m.kind),
    body: m.body,
    sentAt: m.createdAt,
    readAt: Value(m.readAt),
    pending: Value(m.pending),
  );

  // ---- contacts ----

  Stream<List<Contact>> watchContacts() {
    final q = select(contacts).join([innerJoin(attendees, attendees.id.equalsExp(contacts.personId))])
      ..orderBy([OrderingTerm.desc(contacts.metAt)]);
    return q.watch().map(
      (rows) => [
        for (final row in rows)
          Contact(
            person: _person(row.readTable(attendees)),
            metAt: row.readTable(contacts).metAt,
            source: row.readTable(contacts).source,
            note: row.readTable(contacts).note,
            pending: row.readTable(contacts).pending,
          ),
      ],
    );
  }

  Stream<int> watchContactCount() {
    final count = countAll();
    return (selectOnly(contacts)..addColumns([count])).watchSingle().map((r) => r.read(count) ?? 0);
  }

  Future<void> upsertContact(Contact c) => transaction(() async {
    await upsertPeople([c.person]);
    await into(contacts).insertOnConflictUpdate(
      ContactsCompanion.insert(personId: c.person.id, metAt: c.metAt, source: Value(c.source), note: Value(c.note), pending: Value(c.pending)),
    );
  });

  Future<void> setContactPending(String personId, {required bool pending}) =>
      (update(contacts)..where((t) => t.personId.equals(personId))).write(ContactsCompanion(pending: Value(pending)));

  Future<void> deleteContact(String personId) => (delete(contacts)..where((t) => t.personId.equals(personId))).go();

  /// Replaces server contacts but keeps rows still pending locally.
  Future<void> replaceContacts(List<Contact> server) => transaction(() async {
    await (delete(contacts)..where((t) => t.pending.equals(false))).go();
    for (final c in server) {
      await upsertContact(c);
    }
  });
}
