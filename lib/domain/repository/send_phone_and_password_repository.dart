import 'package:dio/dio.dart';
import 'package:ethub/core/services/log_service.dart';

class SendPhoneAndPasswordRepository {
  final Dio dio;
  SendPhoneAndPasswordRepository(this.dio);

  Future<Map<String, dynamic>> register({
    required String phoneNumber,
    required String password,
    required String deviceId,
    required String deviceName,
    required String deviceOs,
    required String appVersion,
  }) async {
    final res = await dio.post(
      '/user/register/',
      data: {
        "phone_number": phoneNumber,
        "password": password,
        "device_id": deviceId,
        "device_name": deviceName,
        "device_os": deviceOs,
        "app_version": appVersion,
      },
    );

    LogService.i("🔎 REGISTER RESPONSE STATUS: ${res.statusCode}");
    LogService.i("🔎 REGISTER RESPONSE DATA: ${res.data}");

    return Map<String, dynamic>.from(res.data as Map);
  }

  Future<Map<String, dynamic>> login({
    required String phoneNumber,
    required String password,
    required String deviceId,
    required String deviceName,
    required String deviceOs,
    required String appVersion,
    required bool isAdmin,
  }) async {
    final res = await dio.post(
      '/user/login/',
      data: {
        "phone_number": phoneNumber,
        "password": password,
        "device_id": deviceId,
        "device_name": deviceName,
        "device_os": deviceOs,
        "app_version": appVersion,
        "is_admin": isAdmin,
      },
    );

    LogService.i("🔎 LOGIN RESPONSE STATUS: ${res.statusCode}");
    LogService.i("🔎 LOGIN RESPONSE DATA: ${res.data}");

    return {
      "access_token": res.data["access_token"],
      "refresh_token": res.data["refresh_token"],
    };
  }
}
