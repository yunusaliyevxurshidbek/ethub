import 'package:ethub/core/services/api_service.dart';
import 'package:ethub/core/services/log_service.dart';
import '../../data/model/faculty_modules_model.dart';

class GetFacultyModulesRepository {
  final ApiService apiService = ApiService();

  Future<FacultyModulesResponse> getFacultyModules({
    required int universityFacultyId,
    int? moduleId,
    int? programId,
    String? programName,
    String? moduleTypeName,
    String? language,
    String? orderBy,
  }) async {
    final query = <String, dynamic>{
      'university_faculty_id': universityFacultyId,
      if (moduleId != null) 'module_id': moduleId,
      if (programId != null) 'program_id': programId,
      if (programName != null) 'program_name': programName,
      if (moduleTypeName != null) 'module_type_name': moduleTypeName,
      if (language != null) 'language': language,
      if (orderBy != null) 'order_by': orderBy,
    };

    final response = await apiService.dio.get(
      '/university/get-faculty-modules/',
      queryParameters: query,
    );
    LogService.i("Faculty Modules data: ${response.data}");
    return FacultyModulesResponse.fromJson(response.data);
  }

}