import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/data/apis.dart';
import 'package:ms27_app/core/db/app_database.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/features/meet/data/cached_directory_repository.dart';
import 'package:ms27_app/features/profile/data/cached_profile_repository.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;

/// Parsing of REAL responses captured from the portal API on the Neon dev
/// branch during the first end-to-end drive (2026-10-18, `test/fixtures/api/`,
/// ids and names sanitised). Guards the shapes the app relies on against the
/// contract as actually served, not as the mock imagines it.
Map<String, Object?> _fixture(String name) => jsonDecode(File('test/fixtures/api/$name.json').readAsStringSync()) as Map<String, Object?>;

class _PagedDirectoryApi implements DirectoryApi {
  _PagedDirectoryApi(this.page);
  final DirectoryPage page;
  @override
  Future<DirectoryPage> fetchDirectory({String? q, String? group, String? cursor}) async => page;
  @override
  Future<PersonDetail> fetchPerson(String id) => throw UnimplementedError();
  @override
  Future<List<Recommendation>> fetchRecommendations() async => const [];
}

void main() {
  // Session parsing needs the zone database at declaration time.
  tzdata.initializeTimeZones();

  group('GET /program (seed, version 1)', () {
    final body = _fixture('program');
    final stages = [for (final j in body['stages']! as List) StageInfo.fromApi((j as Map).cast<String, Object?>())];
    final speakers = [for (final j in body['speakers']! as List) SpeakerInfo.fromApi((j as Map).cast<String, Object?>())];
    final byId = {for (final s in stages) s.id: s};
    final spk = {for (final s in speakers) s.id: s};
    final sessions = [
      for (final j in body['sessions']! as List) Session.fromApiJson((j as Map).cast<String, Object?>(), stages: byId, speakers: spk, version: 1),
    ];

    test('24 sessions, 7 stages, no speakers yet', () {
      expect(sessions, hasLength(24));
      expect(stages, hasLength(7));
      expect(speakers, isEmpty);
      expect(sessions.every((s) => s.title.isNotEmpty && s.endsAt.isAfter(s.startsAt)), isTrue);
    });

    test('ISO UTC instants become Copenhagen minutes of the event day', () {
      final welcome = sessions.firstWhere((s) => s.title.startsWith('Welcome'));
      expect(welcome.startLabel, '09:00'); // 08:00Z in January = 09:00 CET
      expect(welcome.endLabel, '09:20');
      expect(welcome.kind, SessionKind.main);
      expect(welcome.who, 'Hosts and afsendere');
      expect(welcome.loc, 'main');
    });

    test('masterclass carries capacity, bookedCount, room from mapLocation', () {
      final mc = sessions.firstWhere((s) => s.title.startsWith('Measuring outcomes'));
      expect(mc.kind, SessionKind.masterclass);
      expect(mc.capacity, 14);
      expect(mc.baseBooked, 13);
      expect(mc.room, 'mc');
      expect(mc.qaEnabled, isTrue);
    });

    test('breaks map to the info kind and breakout stages become tracks', () {
      expect(sessions.where((s) => s.kind == SessionKind.info), isNotEmpty);
      final breakout = sessions.firstWhere((s) => s.kind == SessionKind.breakout);
      expect(breakout.track, isNotNull);
      expect(byId.values.map((s) => s.slug), contains(breakout.track));
    });
  });

  group('GET /inbox', () {
    test('meeting, chat and seat rows keep their kinds and deep links', () {
      final page = InboxPage.fromJson(_fixture('inbox'));
      expect(page.items, hasLength(5));
      expect(page.unreadCount, 5);
      expect(page.nextCursor, isNull);
      final accepted = page.items.firstWhere((i) => i.title == 'Meeting accepted');
      expect(accepted.kind, InboxKind.meeting);
      expect(accepted.kind.isMeeting, isTrue);
      expect(accepted.read, isFalse);
      expect(accepted.deepLink, startsWith('ms27://meet/meeting/'));
      final chat = page.items.firstWhere((i) => i.kind == InboxKind.chat);
      expect(chat.personId, '00000000-0000-4000-8000-000000000002', reason: 'ms27://meet/chat/<id> → personId');
      final seat = page.items.firstWhere((i) => i.kind == InboxKind.seat);
      expect(seat.sessionId, isNotNull, reason: 'ms27://program/session/<id> → sessionId');
      expect(page.items.first.createdAt.isUtc, isTrue);
    });
  });

  group('GET /directory', () {
    test('people parse with null title/workType and empty interests', () {
      final page = DirectoryPage.fromJson(_fixture('directory'));
      expect(page.people, hasLength(2));
      expect(page.nextCursor, isNull);
      final jonas = page.people.first;
      expect(jonas.name, 'Jonas Sørensen');
      expect(jonas.role, 'CMO, Nordic Retail Group');
      expect(jonas.group, '', reason: 'workType null → no group');
      expect(jonas.isSpeaker, isFalse);
    });

    test('the repository never lists the signed-in attendee herself', () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final page = DirectoryPage.fromJson(_fixture('directory'));
      // Sign in as the first person of the page (an older server returns the caller too).
      await db.kvSet(sessionKvKey, jsonEncode(AuthSession(accountId: page.people.first.id, email: 'me@example.com').toJson()));
      final repo = CachedDirectoryRepository(db, _PagedDirectoryApi(page));
      await repo.refresh();
      final people = await repo.watchPeople().first;
      expect(people.map((p) => p.id), [page.people[1].id]);
      await repo.search(query: 'Jonas');
      expect((await repo.watchPeople().first).map((p) => p.id), [page.people[1].id]);
    });
  });
}
