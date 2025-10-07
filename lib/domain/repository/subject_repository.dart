import 'package:dio/dio.dart';
import 'package:ethub/data/model/subject_model.dart';

class SubjectRepository {
  final Dio dio;

  SubjectRepository(this.dio);

  Future<List<SubjectModel>> fetchAllSubjects({
    int pageSize = 50,
    String? nameFilter,
  }) async {
    try {
      final params = <String, dynamic>{
        "limit": pageSize,
        if (nameFilter != null && nameFilter.isNotEmpty) "name": nameFilter,
      };

      final response = await dio.get(
        "/subject/get-subject-list/",
        queryParameters: params,
      );

      print("API Response: ${response.data}");

      final data = response.data as Map<String, dynamic>;

      final List resultList = data["subjects"] ?? data["results"] ?? [];

      final subjects = <SubjectModel>[];
      for (final s in resultList) {
        subjects.add(SubjectModel.fromJson(s as Map<String, dynamic>));
      }

      return subjects;
    } catch (e) {
      print("Repository Error: $e");
      rethrow;
    }
  }
}