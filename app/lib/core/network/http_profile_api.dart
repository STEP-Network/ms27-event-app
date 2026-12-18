import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../data/apis.dart';
import 'dio_client.dart';

/// `/me*` endpoints. Personal reads are `private, no-store`, so no ETags here.
class HttpProfileApi implements ProfileApi {
  HttpProfileApi(this.dio);
  final Dio dio;

  @override
  Future<MeSnapshot> fetchMe() => guard(() async => MeSnapshot.fromJson(bodyOf(await dio.get<Object?>('/me'))));

  @override
  Future<void> patchMe(Map<String, Object?> body) => guard(() async {
    await dio.patch<Object?>('/me', data: body);
  });

  @override
  Future<void> completeOnboarding() => guard(() async {
    await dio.post<Object?>('/me/onboarding/complete');
  });

  @override
  Future<Map<String, bool>> fetchPrefs() => guard(() async {
    final body = bodyOf(await dio.get<Object?>('/me/prefs'));
    return {for (final e in body.entries) e.key: e.value == true};
  });

  @override
  Future<void> putPrefs(Map<String, bool> prefs) => guard(() async {
    await dio.put<Object?>('/me/prefs', data: prefs);
  });

  @override
  Future<void> putDevice({
    required String pushToken,
    required String provider,
    required String platform,
    String locale = 'en',
    String? appVersion,
    String reminderMode = 'local',
  }) => guard(() async {
    await dio.put<Object?>(
      '/me/devices',
      data: {
        'pushToken': pushToken,
        'provider': provider,
        'platform': platform,
        'locale': locale,
        'appVersion': ?appVersion,
        'reminderMode': reminderMode,
      },
    );
  });

  @override
  Future<void> deleteDevice(String token) => guard(() async {
    await dio.delete<Object?>('/me/devices/${Uri.encodeComponent(token)}');
  });

  @override
  Future<void> deleteAccount() => guard(() async {
    await dio.delete<Object?>('/me');
  });

  @override
  Future<Uint8List> exportMyData() => guard(() async {
    final res = await dio.get<List<int>>('/me/export', options: Options(responseType: ResponseType.bytes));
    return Uint8List.fromList(res.data ?? const []);
  });

  @override
  Future<String> uploadPhoto(Uint8List jpegBytes) => guard(() async {
    final form = FormData.fromMap({
      'file': MultipartFile.fromBytes(jpegBytes, filename: 'photo.jpg', contentType: DioMediaType('image', 'jpeg')),
    });
    final res = await dio.post<Object?>('/me/photo', data: form);
    return bodyOf(res)['photoUrl']! as String;
  });

  @override
  Future<void> deletePhoto() => guard(() async {
    await dio.delete<Object?>('/me/photo');
  });
}
