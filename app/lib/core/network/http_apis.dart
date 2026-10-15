import 'package:dio/dio.dart';

import '../data/apis.dart';
import '../models/models.dart';

// TODO(phase-2): wire each method to the portal endpoints (plan C4) once they exist:
// GET /program, /sessions/:id/availability, /directory, /content/manifest, /lists,
// /partner-slots, /share-templates, /me/agenda, /inbox, /meetings, /me, POST /auth/*.

Never _todo(String endpoint) => throw UnimplementedError('HTTP $endpoint arrives with the portal API (phase 2)');

class HttpProgramApi implements ProgramApi {
  HttpProgramApi(this.dio);
  final Dio dio;

  @override
  Future<List<Session>> fetchSessions() => _todo('GET /program');

  @override
  Future<List<MasterclassAvailability>> fetchAvailability() => _todo('GET /sessions/availability');

  @override
  Future<List<Person>> fetchDirectory() => _todo('GET /directory');
}

class HttpContentApi implements ContentApi {
  HttpContentApi(this.dio);
  final Dio dio;

  @override
  Future<ContentManifest> fetchManifest() async {
    final res = await dio.get<Map<String, Object?>>('/content/manifest');
    final data = res.data ?? const {};
    return ContentManifest(
      versions: ((data['versions'] as Map?) ?? const {}).map((k, v) => MapEntry(k as String, (v as num).toInt())),
      serverTime: DateTime.tryParse((data['serverTime'] as String?) ?? '') ?? DateTime.now(),
    );
  }

  @override
  Future<EventLists> fetchLists() => _todo('GET /lists');

  @override
  Future<List<PromoGroup>> fetchPromo() => _todo('GET /partner-slots');

  @override
  Future<KitTemplates> fetchKit() => _todo('GET /share-templates');
}

class HttpAgendaApi implements AgendaApi {
  HttpAgendaApi(this.dio);
  final Dio dio;

  @override
  Future<List<AgendaItem>> fetchAgenda() => _todo('GET /me/agenda');
}

class HttpInboxApi implements InboxApi {
  HttpInboxApi(this.dio);
  final Dio dio;

  @override
  Future<List<InboxItem>> fetchInbox() => _todo('GET /inbox');
}

class HttpMeetingApi implements MeetingApi {
  HttpMeetingApi(this.dio);
  final Dio dio;

  @override
  Future<List<Meeting>> fetchMeetings() => _todo('GET /meetings');
}

class HttpProfileApi implements ProfileApi {
  HttpProfileApi(this.dio);
  final Dio dio;

  @override
  Future<Profile> fetchMe() => _todo('GET /me');
}

class HttpAuthApi implements AuthApi {
  HttpAuthApi(this.dio);
  final Dio dio;

  @override
  Future<BindResult> bindByEmail({required String email, required String deviceId}) =>
      _todo('POST /auth/start + /auth/verify');

  @override
  Future<void> logout() => _todo('POST /auth/logout');
}
