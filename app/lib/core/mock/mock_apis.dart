import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:path_provider/path_provider.dart';

import '../clock/event_date.dart';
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
    final version = MockServer.manifestVersions[key] ?? 1;
    if (etag == 'mock-$key-$version') return const DocFetch.notModified();
    final body = await _call(_server, 'GET', '/content/$key');
    return DocFetch.value((body['data']! as Map).cast<String, Object?>(), etag: 'mock-$key-$version', version: version);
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
  Future<InboxPage> fetchInbox({String? cursor}) async => InboxPage.fromJson(await _call(_server, 'GET', '/inbox'));
}

class MockDirectoryApi implements DirectoryApi {
  MockDirectoryApi(this._server);
  final MockServer _server;

  @override
  Future<DirectoryPage> fetchDirectory({String? q, String? group, String? cursor}) async =>
      DirectoryPage.fromJson(await _call(_server, 'GET', Uri(path: '/directory', queryParameters: {'q': ?q, 'group': ?group}).toString()));

  @override
  Future<PersonDetail> fetchPerson(String id) async => PersonDetail.fromJson(await _call(_server, 'GET', '/directory/$id'));

  @override
  Future<List<Recommendation>> fetchRecommendations() async {
    final body = await _call(_server, 'GET', '/recommendations/people');
    return [for (final j in (body['people'] as List?) ?? const []) Recommendation.fromApiJson((j! as Map).cast<String, Object?>())];
  }
}

class MockMeetingApi implements MeetingApi {
  MockMeetingApi(this._server);
  final MockServer _server;

  @override
  Future<List<Meeting>> fetchMeetings() async {
    final body = await _call(_server, 'GET', '/meetings');
    return [for (final j in (body['meetings'] as List?) ?? const []) Meeting.fromApiJson((j! as Map).cast<String, Object?>())];
  }

  @override
  Future<MeetingAvailability> fetchAvailability({required String withId}) async =>
      MeetingAvailability.fromJson(await _call(_server, 'GET', '/meetings/availability?with=$withId'), minutesOf: (iso) => EventDate.minutesOfDay(DateTime.parse(iso)));

  @override
  Future<List<MeetingLocation>> fetchLocations() async {
    final body = await _call(_server, 'GET', '/meeting-locations');
    return [for (final j in (body['locations'] as List?) ?? const []) MeetingLocation.fromApiJson((j! as Map).cast<String, Object?>())];
  }

  @override
  Future<LocationAvailability> fetchLocationAvailability({required int startMin, int durationMin = meetingDurationMinutes}) async {
    final iso = Uri.encodeQueryComponent(Meeting.startsAtIsoFor(startMin));
    return LocationAvailability.fromJson(await _call(_server, 'GET', '/meeting-locations/availability?startsAt=$iso&durationMin=$durationMin'), startMin: startMin);
  }

  @override
  Future<List<ChatMessage>> fetchMessages(String meetingId, {DateTime? after}) async {
    final q = after == null ? '' : '?after=${Uri.encodeQueryComponent(after.toUtc().toIso8601String())}';
    final body = await _call(_server, 'GET', '/meetings/$meetingId/messages$q');
    return [for (final j in (body['messages'] as List?) ?? const []) ChatMessage.fromApiJson((j! as Map).cast<String, Object?>(), myAccountId: MockServer.mockAccountId)];
  }
}

class MockContactApi implements ContactApi {
  MockContactApi(this._server);
  final MockServer _server;

  @override
  Future<List<Contact>> fetchContacts() async {
    final body = await _call(_server, 'GET', '/contacts');
    return [for (final j in (body['contacts'] as List?) ?? const []) Contact.fromApiJson((j! as Map).cast<String, Object?>())];
  }

  @override
  Future<Contact> scan(String contactCode) async => Contact.fromApiJson(await _call(_server, 'POST', '/contacts/scan', {'contactCode': contactCode}));

  @override
  Future<Uint8List> fetchVcf() async => Uint8List.fromList(utf8.encode((await _call(_server, 'GET', '/contacts.vcf'))['vcf']! as String));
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
  Future<void> putDevice({required String pushToken, required String provider, required String platform, String locale = 'en', String? appVersion, String reminderMode = 'local'}) =>
      _call(_server, 'PUT', '/me/devices', {'pushToken': pushToken, 'provider': provider, 'platform': platform, 'locale': locale, 'appVersion': appVersion, 'reminderMode': reminderMode});

  @override
  Future<void> deleteDevice(String token) => _call(_server, 'DELETE', '/me/devices/${Uri.encodeComponent(token)}');

  @override
  Future<void> deleteAccount() => _call(_server, 'DELETE', '/me');

  @override
  Future<Uint8List> exportMyData() async =>
      Uint8List.fromList(utf8.encode(jsonEncode({'note': 'mock export', 'account': _server.profile.toJson()})));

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
