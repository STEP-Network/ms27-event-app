import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ms27_app/core/data/api_exception.dart';
import 'package:ms27_app/core/data/apis.dart';
import 'package:ms27_app/core/db/app_database.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/core/network/dio_client.dart';
import 'package:ms27_app/core/network/etag_interceptor.dart';
import 'package:ms27_app/core/network/http_apis.dart';
import 'package:ms27_app/core/outbox/outbox_worker.dart';
import 'package:ms27_app/core/storage/secure_storage.dart';

import '../support/pump_app.dart';

class _Storage extends Mock implements FlutterSecureStorage {}

typedef _Handler = ResponseBody Function(RequestOptions options);

/// Replays canned responses and records every request.
class _FakeAdapter implements HttpClientAdapter {
  _FakeAdapter(this.handler);
  final _Handler handler;
  final List<RequestOptions> requests = [];

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    requests.add(options);
    return handler(options);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody _json(int status, Object body, {Map<String, List<String>>? headers}) => ResponseBody.fromString(
  jsonEncode(body),
  status,
  headers: {Headers.contentTypeHeader: [Headers.jsonContentType], ...?headers},
);

ResponseBody _empty(int status) => ResponseBody.fromString('', status);

const _device = DeviceInfo(id: 'dev-12345678', platform: 'ios', appVersion: '0.1.0+1');

const _account = {
  'id': 'acc-1',
  'role': 'attendee',
  'email': 'maria@stepnetwork.dk',
  'firstName': 'Maria',
  'lastName': 'Andersen',
  'displayName': null,
  'title': null,
  'company': 'STEP Network',
  'photoUrl': null,
  'workType': null,
  'interests': <String>[],
  'directoryVisible': false,
  'fieldVisibility': {'title': true, 'company': true, 'photo': true},
  'locale': 'en',
  'contactCode': 'c-1',
  'onboardedAt': null,
  'createdAt': '2026-10-15T00:00:00Z',
};

void main() {
  setUpAll(ensureTimeZones);

  late _Storage storage;
  late List<String> unauthorized;

  (Dio, _FakeAdapter) build(_Handler handler) {
    final adapter = _FakeAdapter(handler);
    final dio = Dio(BaseOptions(baseUrl: 'http://localhost:3000/api/v1', headers: {'Accept': 'application/json'}))
      ..httpClientAdapter = adapter
      ..interceptors.addAll([
        AuthInterceptor(SecureStore(storage), Future.value('0.1.0+1')),
        EtagInterceptor(),
        ErrorMappingInterceptor(onUnauthorized: unauthorized.add),
      ]);
    return (dio, adapter);
  }

  setUp(() {
    storage = _Storage();
    unauthorized = [];
    when(() => storage.read(key: SecureKeys.authToken)).thenAnswer((_) async => 'ms27_tok');
    when(() => storage.read(key: SecureKeys.deviceId)).thenAnswer((_) async => 'dev-12345678');
  });

  test('every request carries the bearer token and X-Device-Id', () async {
    final (dio, adapter) = build((_) => _json(200, {'accepted': true}));
    await HttpAuthApi(dio).start(email: 'maria@stepnetwork.dk', device: _device);
    final req = adapter.requests.single;
    expect(req.path, '/auth/start');
    expect(req.headers['Authorization'], 'Bearer ms27_tok');
    expect(req.headers['X-Device-Id'], 'dev-12345678');
    expect(req.data, {
      'email': 'maria@stepnetwork.dk',
      'device': {'id': 'dev-12345678', 'platform': 'ios', 'appVersion': '0.1.0+1', 'locale': 'en'},
    });
  });

  test('verify parses 201; bind-qr 409 surfaces the code and masked email hint', () async {
    final (dio, _) = build((o) {
      if (o.path == '/auth/verify') return _json(201, {'token': 'ms27_new', 'account': _account, 'onboardingRequired': true});
      return _json(409, {
        'error': {'code': 'rebind_verification_required', 'message': 'in use', 'details': {'emailHint': 'm***@stepnetwork.dk'}},
      });
    });
    final api = HttpAuthApi(dio);
    final r = await api.verify(email: 'maria@stepnetwork.dk', code: '123456', device: _device);
    expect(r.token, 'ms27_new');
    expect(r.session.accountId, 'acc-1');
    expect(r.profile.name, 'Maria Andersen');
    await expectLater(
      api.bindQr(qr: '12345678', device: _device),
      throwsA(isA<ApiException>().having((e) => e.code, 'code', ApiErrorCodes.rebindVerificationRequired).having((e) => e.emailHint, 'hint', 'm***@stepnetwork.dk')),
    );
    expect(unauthorized, isEmpty);
  });

  test('401 outside /auth raises the session expiry with the server code', () async {
    final (dio, _) = build((o) => _json(401, {'error': {'code': 'invalid_session', 'message': 'revoked'}}));
    await expectLater(HttpProfileApi(dio).fetchMe(), throwsA(isA<ApiException>().having((e) => e.isUnauthorized, '401', isTrue)));
    expect(unauthorized, ['invalid_session']);
    await expectLater(HttpAuthApi(dio).logout(), throwsA(isA<ApiException>()));
    expect(unauthorized, ['invalid_session'], reason: '/auth/* never tears the session down');
  });

  test('transport failures become network ApiExceptions (retryable)', () async {
    final (dio, _) = build((_) => throw const SocketExceptionLike());
    await expectLater(HttpAgendaApi(dio).fetchAgenda(), throwsA(isA<ApiException>().having((e) => e.isRetryable, 'retryable', isTrue)));
  });

  group('GET /program', () {
    final full = {
      'version': 3,
      'stages': [
        {'id': 'st-dt', 'slug': 'dt', 'name': {'en': 'Data', 'da': 'Data'}, 'kind': 'breakout', 'colour': null, 'sortOrder': 1},
      ],
      'speakers': <Object>[],
      'sessions': [
        {
          'id': 's1', 'kind': 'breakout', 'stageId': 'st-dt', 'roomId': null, 'title': {'en': 'T', 'da': 'T'}, 'description': {'en': null, 'da': null},
          'who': 'Someone', 'startsAt': '2027-01-28T09:30:00Z', 'endsAt': '2027-01-28T10:00:00Z', 'speakerIds': <String>[], 'interests': <String>[],
          'capacity': null, 'bookedCount': 0, 'waitlistEnabled': false, 'bookingClosesAt': null, 'qaEnabled': false, 'mapLocation': null, 'updatedAt': '2026-10-15T12:00:00Z',
        },
      ],
    };

    test('full fetch stores the ETag; If-None-Match → 304 → not modified; updated_since → delta', () async {
      var calls = 0;
      final (dio, adapter) = build((o) {
        calls++;
        if (o.headers['If-None-Match'] == '"program:3"' && !o.uri.queryParameters.containsKey('updated_since')) return _empty(304);
        if (o.uri.queryParameters.containsKey('updated_since')) {
          return _json(200, {'version': 4, 'since': o.uri.queryParameters['updated_since'], 'changed': full['sessions'], 'deletedIds': ['gone']}, headers: {'etag': ['"program:4"']});
        }
        return _json(200, full, headers: {'etag': ['"program:3"']});
      });
      final api = HttpProgramApi(dio);
      final first = await api.fetchProgram();
      expect(first, isA<ProgramFull>());
      final f = first as ProgramFull;
      expect(f.etag, '"program:3"');
      expect(f.sessions.single.track, 'dt');
      expect(f.stages.single.slug, 'dt');

      expect(await api.fetchProgram(etag: '"program:3"'), isA<ProgramNotModified>());
      expect(adapter.requests.last.headers['If-None-Match'], '"program:3"');

      // A delta needs the cached stages; without them the client asks for everything.
      expect(await api.fetchProgram(etag: 'old', updatedSince: DateTime.utc(2026, 10, 15)), isA<ProgramFull>());
      final delta = await api.fetchProgram(etag: 'old', updatedSince: DateTime.utc(2026, 10, 15), stages: f.stages);
      expect(delta, isA<ProgramDelta>());
      expect((delta as ProgramDelta).deletedIds, ['gone']);
      expect(delta.changed.single.id, 's1');
      expect(adapter.requests.last.uri.queryParameters['updated_since'], '2026-10-15T00:00:00.000Z');
      expect(calls, 4);
    });
  });

  test('content docs: manifest, lists with base merge, share templates, /content/:key with 304', () async {
    final (dio, adapter) = build((o) {
      switch (o.path) {
        case '/content/manifest':
          return _json(200, {'serverTime': '2026-10-15T12:00:00Z', 'versions': {'program': 1, 'lists': 2}});
        case '/lists':
          return _json(200, {'version': 2, 'interests': [{'slug': 'x', 'label': {'en': 'X', 'da': 'X'}, 'sortOrder': 1}], 'companyTypes': <Object>[], 'ratingTags': <Object>[], 'quickReplies': <Object>[]}, headers: {'etag': ['"lists:2"']});
        case '/content/feature_flags':
          return o.headers['If-None-Match'] == '"ff:1"' ? _empty(304) : _json(200, {'key': 'feature_flags', 'version': 1, 'publishedAt': null, 'data': {'kit': true}}, headers: {'etag': ['"ff:1"']});
      }
      return _json(404, {'error': {'code': 'not_found', 'message': ''}});
    });
    final api = HttpContentApi(dio);
    expect((await api.fetchManifest()).versions['lists'], 2);
    final lists = await api.fetchLists(base: testLists);
    expect(lists.value!.interests.single.id, 'x');
    expect(lists.value!.tracks, testLists.tracks);
    expect(lists.etag, '"lists:2"');
    final ff = await api.fetchDoc('feature_flags');
    expect(ff.value, {'kit': true});
    expect((await api.fetchDoc('feature_flags', etag: '"ff:1"')).modified, isFalse);
    expect(adapter.requests.last.path, '/content/feature_flags');
  });

  test('agenda, availability and booking outcomes parse the documented shapes', () async {
    final (dio, _) = build((o) {
      switch (o.path) {
        case '/me/agenda':
          return _json(200, {'items': [{'sessionId': 'a', 'kind': 'added', 'waitlistPosition': null, 'createdAt': 'x'}], 'bookings': [{'sessionId': 'b', 'status': 'booked', 'createdAt': 'x', 'promotedAt': null}]});
        case '/sessions/b/availability':
          return _json(200, {'capacity': 10, 'booked': 10, 'seatsLeft': 0, 'waitlistEnabled': true, 'waitlistLength': 4, 'myStatus': 'booked'});
        case '/sessions/b/book':
          return o.method == 'DELETE' ? _empty(204) : _json(202, {'kind': 'waitlisted', 'position': 5});
      }
      return _empty(500);
    });
    final agenda = await HttpAgendaApi(dio).fetchAgenda();
    expect(agenda.map((i) => '${i.sessionId}:${i.kind.name}'), ['a:added', 'b:booked']);
    final mc = HttpMasterclassApi(dio);
    final a = await mc.fetchAvailability('b');
    expect(a.bookedByOthers, 9);
    expect(a.waitlistCount, 4);
    final outcome = await mc.book('b');
    expect(outcome.waitlisted, isTrue);
    expect(outcome.position, 5);
    await mc.cancel('b');
  });

  test('outbox transport sends Idempotency-Key = row id and tolerates empty 204 bodies', () async {
    final (dio, adapter) = build((_) => _empty(204));
    final row = OutboxRow(id: 'row-1', createdAt: DateTime(2027), method: 'DELETE', path: '/sessions/b/book', priority: 0, attempts: 0, nextAttemptAt: DateTime(2027), status: 'pending');
    final result = await HttpOutboxTransport(dio).send(row);
    expect(result.isOk, isTrue);
    expect(result.statusCode, 204);
    expect(adapter.requests.single.headers['Idempotency-Key'], 'row-1');
  });

  test('PATCH /me and PUT /me/prefs send the documented bodies', () async {
    final (dio, adapter) = build((_) => _json(200, _account));
    final api = HttpProfileApi(dio);
    await api.patchMe(const Profile(name: 'Maria A').toPatchBody());
    expect(adapter.requests.last.method, 'PATCH');
    expect((adapter.requests.last.data as Map)['displayName'], 'Maria A');
    await api.putPrefs({'reminders': false});
    expect(adapter.requests.last.path, '/me/prefs');
    expect(adapter.requests.last.data, {'reminders': false});
    await api.completeOnboarding();
    expect(adapter.requests.last.path, '/me/onboarding/complete');
    await api.deleteAccount();
    expect(adapter.requests.last.method, 'DELETE');
    expect(adapter.requests.last.path, '/me');
  });
}

/// Stands in for a socket failure inside the fake adapter.
class SocketExceptionLike implements Exception {
  const SocketExceptionLike();
}
