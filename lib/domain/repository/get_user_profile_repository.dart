import 'package:ethub/core/services/api_service.dart';
import 'package:ethub/core/utils/my_shared_preferences.dart';
import 'package:ethub/data/model/profile/get_user_profile_detail_model.dart';

class GetUserProfileDetailsRepository {
  final ApiService apiService = ApiService();

  Future<GetUserProfileDetailModel> getUserProfileDetails() async {
    try {
      final userId = MySharedPreferences.getUserId();
      final response = await apiService.dio.get(
        "/user/get-user-profile-detail/",
        queryParameters: {"user_id": userId},
      );

      return GetUserProfileDetailModel.fromJson(response.data);
    } catch(e) {
      rethrow;
    }
  }
}