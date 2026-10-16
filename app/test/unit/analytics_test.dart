import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/analytics/analytics_batch.dart';
import 'package:ms27_app/core/analytics/analytics_sink.dart';
import 'package:ms27_app/core/data/apis.dart';
import 'package:ms27_app/core/db/app_database.dart';
import 'package:ms27_app/core/mock/mock_apis.dart';

import 'mock_server_test.dart' show testServer;

class _RecordingApi implements AnalyticsApi {
  final List<Map<String, Object?>> bodies = [];
  final List<String> keys = [];
  bool fail = false;

  @override
  Future<void> postBatch(Map<String, Object?> body, {required String idempotencyKey}) async {
    if (fail) throw StateError('offline');
    bodies.add(body);
    keys.add(idempotencyKey);
  }
}

AnalyticsEventRow _counter(int id, {String kind = 'strip_impression', String ref = 's1', int n = 1}) =>
    AnalyticsEventRow(id: id, kind: kind, refId: ref, n: n, minute: DateTime.utc(2027, 1, 28, 9, 5), occurredAt: DateTime.utc(2027, 1, 28, 9, 5));

AnalyticsEventRow _event(int id) => AnalyticsEventRow(id: id, kind: 'screen', refId: 'kit', n: 1, occurredAt: DateTime.utc(2027, 1, 28, 9, 5, 30));

void main() {
  group('batch helpers', () {
    test('minuteBucket drops seconds and normalises to UTC', () {
      expect(minuteBucket(DateTime.utc(2027, 1, 28, 9, 5, 59, 900)), DateTime.utc(2027, 1, 28, 9, 5));
      expect(minuteBucket(DateTime.utc(2027, 1, 28, 9, 5)).isUtc, isTrue);
    });

    test('batchBody follows the API shape', () {
      final body = batchBody([_counter(1, n: 3), _event(2)]);
      expect(body['counters'], [
        {'kind': 'strip_impression', 'refId': 's1', 'n': 3, 'minute': '2027-01-28T09:05:00.000Z'},
      ]);
      expect(body['events'], [
        {'kind': 'screen', 'refId': 'kit', 'occurredAt': '2027-01-28T09:05:30.000Z'},
      ]);
    });

    test('splitBatches respects ≤200 counters and ≤100 events per request', () {
      final rows = [for (var i = 0; i < 450; i++) _counter(i), for (var i = 0; i < 150; i++) _event(1000 + i)];
      final batches = splitBatches(rows);
      expect(batches.length, 3);
      expect(batches[0].where(isCounter).length, 200);
      expect(batches[0].where((r) => !isCounter(r)).length, 100);
      expect(batches[2].where(isCounter).length, 50);
      expect(batches[2].where((r) => !isCounter(r)).length, 0);
    });
  });

  group('DriftAnalyticsSink', () {
    late AppDatabase db;
    late _RecordingApi api;
    var clock = DateTime.utc(2027, 1, 28, 9, 5, 10);

    setUp(() {
      db = AppDatabase(NativeDatabase.memory());
      api = _RecordingApi();
    });
    tearDown(() => db.close());

    DriftAnalyticsSink sink({bool bound = true}) => DriftAnalyticsSink(db, api, canSend: () async => bound, now: () => clock);

    test('counters in the same minute merge; events append; flush drains and deletes', () async {
      final s = sink();
      s.count(AnalyticsKinds.stripImpression, 'slot-1');
      s.count(AnalyticsKinds.stripImpression, 'slot-1');
      clock = clock.add(const Duration(minutes: 1));
      s.count(AnalyticsKinds.stripImpression, 'slot-1');
      s.count(AnalyticsKinds.kitSave, 'classic');
      s.event('kit_ai_tap', refId: 'topics', meta: {'lang': 'da'});
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(await db.analyticsDao.count(), 4);

      await s.flush();
      expect(api.bodies, hasLength(1));
      final counters = (api.bodies.single['counters']! as List).cast<Map<String, Object?>>();
      expect(counters.firstWhere((c) => c['minute'] == '2027-01-28T09:05:00.000Z')['n'], 2);
      expect(counters.where((c) => c['kind'] == 'kit_save').single['refId'], 'classic');
      expect((api.bodies.single['events']! as List).single, containsPair('meta', {'lang': 'da'}));
      expect(api.keys.single, isNotEmpty);
      expect(await db.analyticsDao.count(), 0);
    });

    test('nothing is sent without a session and rows survive a failed post', () async {
      final s = sink(bound: false);
      s.count(AnalyticsKinds.stripTap, 'slot-2');
      await Future<void>.delayed(const Duration(milliseconds: 50));
      await s.flush();
      expect(api.bodies, isEmpty);
      expect(await db.analyticsDao.count(), 1);

      final online = sink();
      api.fail = true;
      await online.flush();
      expect(await db.analyticsDao.count(), 1);
      api.fail = false;
      await online.flush();
      expect(await db.analyticsDao.count(), 0);
    });

    test('more than one batch when the queue exceeds the limits', () async {
      for (var i = 0; i < 250; i++) {
        await db.analyticsDao.bump(kind: 'strip_impression', refId: 'slot-$i', minute: DateTime.utc(2027, 1, 28, 9));
      }
      await sink().flush();
      expect(api.bodies.length, 2);
      expect((api.bodies[0]['counters']! as List).length, 200);
      expect((api.bodies[1]['counters']! as List).length, 50);
    });

    test('mock server accepts a batch and rejects an oversized one', () async {
      final mock = MockAnalyticsApi(testServer());
      await mock.postBatch(batchBody([_counter(1)]), idempotencyKey: 'k1');
      await expectLater(
        mock.postBatch(batchBody([for (var i = 0; i < 201; i++) _counter(i, ref: 'r$i')]), idempotencyKey: 'k2'),
        throwsA(anything),
      );
    });
  });
}
