import 'package:dio/dio.dart';

import '../data/apis.dart';
import '../models/models.dart';
import 'dio_client.dart';

export 'http_analytics_api.dart';
export 'http_auth_api.dart';
export 'http_content_api.dart';
export 'http_profile_api.dart';
export 'http_program_api.dart';
export 'http_social_apis.dart';

/// `GET /me/agenda` → `{items, bookings}` merged into agenda items.
class HttpAgendaApi implements AgendaApi {
  HttpAgendaApi(this.dio);
  final Dio dio;

  @override
  Future<List<AgendaItem>> fetchAgenda() => guard(() async => AgendaItem.listFromApi(bodyOf(await dio.get<Object?>('/me/agenda'))));
}
