import 'package:dio/dio.dart';

import '../data/apis.dart';
import '../models/models.dart';
import 'dio_client.dart';

export 'http_analytics_api.dart';
export 'http_auth_api.dart';
export 'http_content_api.dart';
export 'http_profile_api.dart';
export 'http_program_api.dart';

/// `GET /me/agenda` → `{items, bookings}` merged into agenda items.
class HttpAgendaApi implements AgendaApi {
  HttpAgendaApi(this.dio);
  final Dio dio;

  @override
  Future<List<AgendaItem>> fetchAgenda() => guard(() async => AgendaItem.listFromApi(bodyOf(await dio.get<Object?>('/me/agenda'))));
}

/// `GET /inbox` arrives in phase 3 (push + inbox). Empty until then so the sync
/// never fails on it.
class HttpInboxApi implements InboxApi {
  HttpInboxApi(this.dio);
  final Dio dio;

  @override
  Future<List<InboxItem>> fetchInbox() async => const [];
}

/// `GET /meetings` arrives in phase 3.
class HttpMeetingApi implements MeetingApi {
  HttpMeetingApi(this.dio);
  final Dio dio;

  @override
  Future<List<Meeting>> fetchMeetings() async => const [];
}
