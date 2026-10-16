import 'package:dio/dio.dart';

import '../data/apis.dart';
import 'dio_client.dart';

/// `POST /analytics/batch` with an `Idempotency-Key` per batch.
class HttpAnalyticsApi implements AnalyticsApi {
  HttpAnalyticsApi(this.dio);
  final Dio dio;

  @override
  Future<void> postBatch(Map<String, Object?> body, {required String idempotencyKey}) => guard(() async {
    await dio.post<Object?>('/analytics/batch', data: body, options: Options(headers: {'Idempotency-Key': idempotencyKey}));
  });
}
