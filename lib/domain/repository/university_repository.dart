import 'package:dio/dio.dart';
import 'package:ethub/data/model/universities_model.dart';

class UniversityRepository {
  final Dio dio;

  UniversityRepository(this.dio);

  Future<List<UniversityModel>> fetchAllUniversities({
    int pageSize = 50,
    String? nameFilter,
    int? programId,
    String? facultyName,
    String? category,
    bool? isSubscribed,
  }) async {
    final universities = <UniversityModel>[];
    int? cursor;
    bool hasNext = true;

    while (hasNext) {
      final params = <String, dynamic>{
        "limit": pageSize,
        if (cursor != null) "cursor": cursor,
        if (nameFilter != null && nameFilter.isNotEmpty) "name": nameFilter,
        if (programId != null) "program_id": programId,
        if (facultyName != null && facultyName.isNotEmpty) "faculty_name": facultyName,
        if (category != null && category.isNotEmpty) "category": category,
        if (isSubscribed != null) "is_subscribed": isSubscribed,
      };

      final response = await dio.get(
        "/university/get-universities/",
        queryParameters: params,
      );

      final data = response.data as Map<String, dynamic>;
      final List resultList = data["results"] ?? [];

      for (final u in resultList) {
        universities.add(UniversityModel.fromJson(u as Map<String, dynamic>));
      }

      cursor = data["next_cursor"] as int?;
      hasNext = data["has_next"] as bool? ?? false;
    }

    return universities;
  }

}
