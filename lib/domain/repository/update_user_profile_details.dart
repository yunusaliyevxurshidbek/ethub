import 'package:dio/dio.dart';
import 'package:ethub/core/services/api_service.dart';
import 'package:ethub/core/utils/my_shared_preferences.dart';

class UpdateUserProfileDetailsRepository {
  final ApiService _apiService = ApiService();

  Future<Response> updateUserProfile({
    String? fullName,
    String? phoneNumber,
    String? dateOfBirth,
    int? profilePictureId,
    int? regionId,
    int? districtId,
    String? address,
    String? language,
}) async {
    final userId = MySharedPreferences.getUserId();

    if (userId == null) {
      throw Exception("User id not found");
    }

    try {
      final response = await _apiService.dio.put(
        '/user/update/profile/',
        queryParameters: {"user_id": userId},
        data: {
          if (fullName != null) "full_name": fullName,
          if (phoneNumber != null) "phone_number": phoneNumber,
          if (dateOfBirth != null) "date_of_birth": dateOfBirth,
          if (profilePictureId != null) "profile_picture_id": profilePictureId,
          if (regionId != null) "region_id": regionId,
          if (districtId != null) "district_id": districtId,
          if (address != null) "address": address,
          if (language != null) "language": language,
        }
      );
      return response;
    } on DioException catch(e) {
      throw Exception(e.response?.data ?? e.message);
    }
  }
}