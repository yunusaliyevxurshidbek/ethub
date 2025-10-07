import 'package:ethub/core/services/api_service.dart';
import '../../data/model/faculty_model.dart';

class UniversityDetailRepository {
  ApiService apiService = ApiService();

  UniversityDetailRepository(this.apiService);

  Future<UniversityDetailModel> fetchUniversityDetail(int universityId) async {
    final response = await apiService.dio.get(
      "/university/get-university-detail/",
      queryParameters: {"university_id": universityId},
    );

    return UniversityDetailModel.fromJson(response.data as Map<String, dynamic>);
  }
}
