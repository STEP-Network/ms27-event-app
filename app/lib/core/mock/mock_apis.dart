import '../data/api_exception.dart';
import '../data/apis.dart';
import '../models/models.dart';
import 'mock_server.dart';

class MockProgramApi implements ProgramApi {
  MockProgramApi(this._server);
  final MockServer _server;

  @override
  Future<List<Session>> fetchSessions() async {
    await _server.ensureLoaded();
    await _server.latency();
    return _server.sessions;
  }

  @override
  Future<List<MasterclassAvailability>> fetchAvailability() async {
    await _server.ensureLoaded();
    await _server.latency();
    return _server.availability();
  }

  @override
  Future<List<Person>> fetchDirectory() async {
    await _server.ensureLoaded();
    await _server.latency();
    return _server.people;
  }
}

class MockContentApi implements ContentApi {
  MockContentApi(this._server);
  final MockServer _server;

  @override
  Future<ContentManifest> fetchManifest() async {
    await _server.ensureLoaded();
    return ContentManifest(versions: const {'program': 1, 'lists': 1, 'promo': 1, 'kit': 1}, serverTime: DateTime.now());
  }

  @override
  Future<EventLists> fetchLists() async {
    await _server.ensureLoaded();
    await _server.latency();
    return _server.lists;
  }

  @override
  Future<List<PromoGroup>> fetchPromo() async {
    await _server.ensureLoaded();
    await _server.latency();
    return _server.promo;
  }

  @override
  Future<KitTemplates> fetchKit() async {
    await _server.ensureLoaded();
    await _server.latency();
    return _server.kit;
  }
}

class MockAgendaApi implements AgendaApi {
  MockAgendaApi(this._server);
  final MockServer _server;

  @override
  Future<List<AgendaItem>> fetchAgenda() async {
    await _server.ensureLoaded();
    await _server.latency();
    return [for (final e in _server.agenda.entries) AgendaItem(sessionId: e.key, kind: e.value)];
  }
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
  Future<Profile> fetchMe() async {
    await _server.ensureLoaded();
    await _server.latency();
    return _server.profile;
  }
}

class MockAuthApi implements AuthApi {
  MockAuthApi(this._server);
  final MockServer _server;

  @override
  Future<BindResult> bindByEmail({required String email, required String deviceId}) async {
    final res = await _server.handle('POST', '/auth/bind', {'email': email, 'device': deviceId});
    if (res.status >= 400) {
      final err = res.body['error'] as Map<String, Object?>? ?? const {};
      throw ApiException(statusCode: res.status, code: (err['code'] as String?) ?? 'error', message: (err['message'] as String?) ?? '');
    }
    return BindResult(
      token: res.body['token']! as String,
      session: AuthSession.fromJson(res.body['account']! as Map<String, Object?>),
      profile: Profile.fromJson(res.body['profile']! as Map<String, Object?>),
      onboardingRequired: res.body['onboardingRequired'] == true,
    );
  }

  @override
  Future<void> logout() => _server.handle('POST', '/auth/logout', null);
}
