import 'dart:io';
import 'dart:typed_data';

import 'package:path_provider/path_provider.dart';

import '../data/api_exception.dart';
import '../data/apis.dart';
import '../models/models.dart';
import 'mock_server.dart';

/// Mock seams over [MockServer]. Reads return the prototype data directly; auth
/// and personal calls go through `MockServer.handle` so status codes and error
/// envelopes match the real API.
Future<Map<String, Object?>> _call(MockServer server, String method, String path, [Map<String, Object?>? body]) async {
  final res = await server.handle(method, path, body);
  if (res.isError) throw res.toException();
  return res.body;
}

class MockProgramApi implements ProgramApi {
  MockProgramApi(this._server);
  final MockServer _server;

  @override
  Future<ProgramFetch> fetchProgram({
    String? etag,
    DateTime? updatedSince,
    List<StageInfo> stages = const [],
    List<SpeakerInfo> speakers = const [],
  }) async {
    await _server.ensureLoaded();
    await _server.latency();
    if (etag == 'mock-program-1') return const ProgramNotModified();
    return ProgramFull(
      version: 1,
      etag: 'mock-program-1',
      sessions: _server.sessions,
      stages: [
        for (final (i, t) in _server.lists.tracks.indexed) StageInfo(id: t.id, slug: t.id, name: t.label, kind: 'breakout', sortOrder: i),
      ],
      speakers: const [],
    );
  }

  @override
  Future<List<Person>> fetchDirectory() async {
    await _server.ensureLoaded();
    await _server.latency();
    return _server.people;
  }
}

class MockMasterclassApi implements MasterclassApi {
  MockMasterclassApi(this._server);
  final MockServer _server;

  @override
  Future<MasterclassAvailability> fetchAvailability(String sessionId) async =>
      MasterclassAvailability.fromApi(sessionId, await _call(_server, 'GET', '/sessions/$sessionId/availability'));

  @override
  Future<BookOutcome> book(String sessionId) async => BookOutcome.fromJson(await _call(_server, 'POST', '/sessions/$sessionId/book'));

  @override
  Future<void> cancel(String sessionId) => _call(_server, 'DELETE', '/sessions/$sessionId/book');
}

class MockContentApi implements ContentApi {
  MockContentApi(this._server);
  final MockServer _server;

  @override
  Future<ContentManifest> fetchManifest() async {
    final body = await _call(_server, 'GET', '/content/manifest');
    return ContentManifest(
      versions: (body['versions']! as Map).map((k, v) => MapEntry(k as String, v as int)),
      serverTime: DateTime.now(),
    );
  }

  @override
  Future<DocFetch<EventLists>> fetchLists({String? etag, EventLists base = const EventLists()}) async {
    await _server.ensureLoaded();
    await _server.latency();
    if (etag == 'mock-lists-1') return const DocFetch.notModified();
    return DocFetch.value(_server.lists, etag: 'mock-lists-1', version: 1);
  }

  @override
  Future<DocFetch<KitTemplates>> fetchShareTemplates({String? etag, KitTemplates? base}) async {
    await _server.ensureLoaded();
    await _server.latency();
    if (etag == 'mock-kit-1') return const DocFetch.notModified();
    return DocFetch.value(_server.kit, etag: 'mock-kit-1', version: 1);
  }

  @override
  Future<DocFetch<Map<String, Object?>>> fetchDoc(String key, {String? etag}) async {
    if (etag == 'mock-$key-1') return const DocFetch.notModified();
    final body = await _call(_server, 'GET', '/content/$key');
    return DocFetch.value((body['data']! as Map).cast<String, Object?>(), etag: 'mock-$key-1', version: 1);
  }

  @override
  Future<Map<String, Object?>?> fetchPartnersDoc() => _call(_server, 'GET', '/partners');

  @override
  Future<Map<String, Object?>?> fetchPartnerSlotsDoc() => _call(_server, 'GET', '/partner-slots');
}

class MockAnalyticsApi implements AnalyticsApi {
  MockAnalyticsApi(this._server);
  final MockServer _server;

  @override
  Future<void> postBatch(Map<String, Object?> body, {required String idempotencyKey}) => _call(_server, 'POST', '/analytics/batch', body);
}

class MockAgendaApi implements AgendaApi {
  MockAgendaApi(this._server);
  final MockServer _server;

  @override
  Future<List<AgendaItem>> fetchAgenda() async => AgendaItem.listFromApi(await _call(_server, 'GET', '/me/agenda'));
}

class MockInboxApi implements InboxApi {
  MockInboxApi(this._server);
  final MockServer _server;

  @override
  Future<List<InboxItem>> fetchInbox() async {
    await _server.ensureLoaded();
    await _server.latency();
    return List.of(_server.inbox);
  }
}

class MockMeetingApi implements MeetingApi {
  MockMeetingApi(this._server);
  final MockServer _server;

  @override
  Future<List<Meeting>> fetchMeetings() async {
    await _server.ensureLoaded();
    await _server.latency();
    return List.of(_server.meetings);
  }
}

class MockProfileApi implements ProfileApi {
  MockProfileApi(this._server);
  final MockServer _server;

  @override
  Future<MeSnapshot> fetchMe() async => MeSnapshot.fromJson(await _call(_server, 'GET', '/me'));

  @override
  Future<void> patchMe(Map<String, Object?> body) => _call(_server, 'PATCH', '/me', body);

  @override
  Future<void> completeOnboarding() => _call(_server, 'POST', '/me/onboarding/complete');

  @override
  Future<Map<String, bool>> fetchPrefs() async {
    final body = await _call(_server, 'GET', '/me/prefs');
    return {for (final e in body.entries) e.key: e.value == true};
  }

  @override
  Future<void> putPrefs(Map<String, bool> prefs) => _call(_server, 'PUT', '/me/prefs', prefs);

  @override
  Future<void> putDevice({required String fcmToken, required String platform, String locale = 'en', String? appVersion, String reminderMode = 'local'}) =>
      _call(_server, 'PUT', '/me/devices', {'fcmToken': fcmToken, 'platform': platform, 'locale': locale, 'appVersion': appVersion, 'reminderMode': reminderMode});

  @override
  Future<void> deleteDevice(String fcmToken) => _call(_server, 'DELETE', '/me/devices/$fcmToken');

  @override
  Future<void> deleteAccount() => _call(_server, 'DELETE', '/me');

  /// "Stores" the photo in the app's support directory and hands the server a
  /// `file://` URL, so the preview, the kit and the mock account all agree.
  @override
  Future<String> uploadPhoto(Uint8List jpegBytes) async {
    if (jpegBytes.length > 1024 * 1024) throw const ApiException(statusCode: 400, code: ApiErrorCodes.validationFailed, message: 'Photo is larger than 1 MB');
    final dir = await getApplicationSupportDirectory();
    final file = File('${dir.path}/mock_photo_${DateTime.now().millisecondsSinceEpoch}.jpg');
    await file.writeAsBytes(jpegBytes, flush: true);
    final url = file.uri.toString();
    final body = await _call(_server, 'POST', '/me/photo', {'photoUrl': url});
    return body['photoUrl']! as String;
  }

  @override
  Future<void> deletePhoto() => _call(_server, 'DELETE', '/me/photo');
}

class MockAuthApi implements AuthApi {
  MockAuthApi(this._server);
  final MockServer _server;

  @override
  Future<void> start({required String email, required DeviceInfo device}) => _call(_server, 'POST', '/auth/start', {'email': email, 'device': device.toJson()});

  @override
  Future<BindResult> verify({required String email, required String code, required DeviceInfo device}) async =>
      BindResult.fromJson(await _call(_server, 'POST', '/auth/verify', {'email': email, 'code': code, 'device': device.toJson()}));

  @override
  Future<BindResult> bindQr({required String qr, required DeviceInfo device}) async =>
      BindResult.fromJson(await _call(_server, 'POST', '/auth/bind-qr', {'qr': qr, 'device': device.toJson()}));

  @override
  Future<void> staffRequestCode({required String email, required DeviceInfo device}) =>
      _call(_server, 'POST', '/auth/staff/request-code', {'email': email, 'device': device.toJson()});

  @override
  Future<BindResult> staffVerify({required String email, required String code, required DeviceInfo device}) async =>
      BindResult.fromJson(await _call(_server, 'POST', '/auth/staff/verify', {'email': email, 'code': code, 'device': device.toJson()}));

  @override
  Future<void> logout() => _call(_server, 'POST', '/auth/logout');
}
