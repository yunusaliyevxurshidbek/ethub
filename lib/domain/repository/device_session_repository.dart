import 'package:dio/dio.dart';
import 'package:ethub/core/services/api_service.dart';
import 'package:ethub/data/model/device_session_model.dart';

class DeviceSessionsRepository {
  final ApiService apiService = ApiService();

  Future<List<DeviceSessionModel>> fetchDeviceSessions() async {
    final response = await apiService.dio.get(
      "/user/get-user-device-sessions/",
      queryParameters: {
        "is_removed": false,
      },
    );

    if (response.statusCode == 200) {
      final data = response.data as List;
      return data.map((e) => DeviceSessionModel.fromJson(e)).toList();
    } else {
      throw Exception(
          "Failed to load device sessions (code: ${response.statusCode})");
    }
  }


  Future<void> logoutFromDevice(String userDeviceId) async {
    try {
      await apiService.dio.put(
        "/user/update-user-device-session/$userDeviceId/",
      );
    } on DioException catch (e) {
      throw Exception(
          e.response?.data["message"] ?? "Failed to logout from device");
    }
  }
}

