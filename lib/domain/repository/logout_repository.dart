import 'package:ethub/core/services/api_service.dart';
import 'package:ethub/core/services/log_service.dart';
import 'package:ethub/core/utils/my_shared_preferences.dart';

class LogoutRepository {
  ApiService apiService = ApiService();

  Future<void> logout() async {
    final refreshToken = MySharedPreferences.getRefreshToken();

    if (refreshToken == null) return;

    try {
      final response = await apiService.dio.post(
        "/user/logout/",
        data: {
          "refresh_token": refreshToken,
        }
      );
      if (response.statusCode == 200) {
        LogService.i("Logout successfully");
      } else {
        throw Exception("Logout failed");
      }
    } catch(e) {
      throw Exception(e.toString());
    }
  }
}