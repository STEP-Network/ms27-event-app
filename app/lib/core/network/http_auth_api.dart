import 'package:dio/dio.dart';

import '../data/apis.dart';
import 'dio_client.dart';

/// `/auth/*` (plan C3). Bodies carry the device record; the bearer token is only
/// handed back to the caller, which stores it in secure storage.
class HttpAuthApi implements AuthApi {
  HttpAuthApi(this.dio);
  final Dio dio;

  @override
  Future<void> start({required String email, required DeviceInfo device}) => guard(() async {
    await dio.post<Object?>('/auth/start', data: {'email': email, 'device': device.toJson()});
  });

  @override
  Future<BindResult> verify({required String email, required String code, required DeviceInfo device}) => guard(() async {
    final res = await dio.post<Object?>('/auth/verify', data: {'email': email, 'code': code, 'device': device.toJson()});
    return BindResult.fromJson(bodyOf(res));
  });

  @override
  Future<BindResult> bindQr({required String qr, required DeviceInfo device}) => guard(() async {
    final res = await dio.post<Object?>('/auth/bind-qr', data: {'qr': qr, 'device': device.toJson()});
    return BindResult.fromJson(bodyOf(res));
  });

  @override
  Future<void> staffRequestCode({required String email, required DeviceInfo device}) => guard(() async {
    await dio.post<Object?>('/auth/staff/request-code', data: {'email': email, 'device': device.toJson()});
  });

  @override
  Future<BindResult> staffVerify({required String email, required String code, required DeviceInfo device}) => guard(() async {
    final res = await dio.post<Object?>('/auth/staff/verify', data: {'email': email, 'code': code, 'device': device.toJson()});
    return BindResult.fromJson(bodyOf(res));
  });

  @override
  Future<void> logout() => guard(() async {
    await dio.post<Object?>('/auth/logout');
  });
}
