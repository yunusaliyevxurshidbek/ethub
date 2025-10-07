import 'package:dio/dio.dart';
import 'package:ethub/core/services/api_service.dart';
import 'package:ethub/core/services/log_service.dart';

class AuthRepository {
  final ApiService _apiService = ApiService();

  Future<Response> verifyPhone(String phoneNumber) async {
    try {
      final response = await _apiService.dio.post(
        "/user/verify-phone/",
        data: {"phone_number": phoneNumber},
      );


      LogService.i("✅ verifyPhone response: ${response.data}");

      return response;
    } on DioException catch(e) {
      LogService.e("❌ Dio error: ${e.response?.data}");
      throw Exception('Verify number request denied: ${e.message}');
    }
  }
}