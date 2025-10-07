import '../../core/helper/json_cast.dart';

class FacultyModulesResponse {
  final UniversityFaculty universityFaculty;
  final int modulesCount;
  final List<Module> modules;

  FacultyModulesResponse({
    required this.universityFaculty,
    required this.modulesCount,
    required this.modules,
  });

  factory FacultyModulesResponse.fromJson(Map<String, dynamic> json) {
    return FacultyModulesResponse(
      universityFaculty: UniversityFaculty.fromJson(json['university_faculty'] ?? {}),
      modulesCount: asInt(json['modules_count']),
      modules: asList(json['modules'], (e) => Module.fromJson(e)),
    );
  }
}

class UniversityFaculty {
  final int id;
  final int universityId;
  final int facultyId;
  final int grantPlaces;
  final int contractPlaces;
  final int totalAdmitted;

  UniversityFaculty({
    required this.id,
    required this.universityId,
    required this.facultyId,
    required this.grantPlaces,
    required this.contractPlaces,
    required this.totalAdmitted,
  });

  factory UniversityFaculty.fromJson(Map<String, dynamic> json) {
    return UniversityFaculty(
      id: asInt(json['id']),
      universityId: asInt(json['university_id']),
      facultyId: asInt(json['faculty_id']),
      grantPlaces: asInt(json['grant_places']),
      contractPlaces: asInt(json['contract_places']),
      totalAdmitted: asInt(json['total_admitted']),
    );
  }
}

class Module {
  final int id;
  final ModuleInfo module;
  final String code;
  final String description;
  final Program program;
  final int durationYears;
  final List<String> languages;
  final List<Price> prices;
  final List<StudySubject> studySubjects;
  final List<ExamSubject> examSubjects;
  final List<UniversityProfile> universityProfiles;

  Module({
    required this.id,
    required this.module,
    required this.code,
    required this.description,
    required this.program,
    required this.durationYears,
    required this.languages,
    required this.prices,
    required this.studySubjects,
    required this.examSubjects,
    required this.universityProfiles,
  });

  factory Module.fromJson(Map<String, dynamic> json) {
    return Module(
      id: asInt(json['id']),
      module: ModuleInfo.fromJson(json['module'] ?? {}),
      code: asString(json['code']),
      description: asString(json['description']),
      program: Program.fromJson(json['program'] ?? {}),
      durationYears: asInt(json['duration_years']),
      languages: asList(json['languages'], (e) => asString(e)),
      prices: asList(json['prices'], (e) => Price.fromJson(e)),
      studySubjects: asList(json['study_subjects'], (e) => StudySubject.fromJson(e)),
      examSubjects: asList(json['exam_subjects'], (e) => ExamSubject.fromJson(e)),
      universityProfiles: asList(json['university_profiles'], (e) => UniversityProfile.fromJson(e)),
    );
  }
}

class ModuleInfo {
  final int id;
  final String name;

  ModuleInfo({required this.id, required this.name});

  factory ModuleInfo.fromJson(Map<String, dynamic> json) {
    return ModuleInfo(
      id: asInt(json['id']),
      name: asString(json['name']),
    );
  }
}

class Program {
  final int id;
  final String name;

  Program({required this.id, required this.name});

  factory Program.fromJson(Map<String, dynamic> json) {
    return Program(
      id: asInt(json['id']),
      name: asString(json['name']),
    );
  }
}

class Price {
  final int moduleTypeId;
  final String moduleTypeName;
  final double price;

  Price({
    required this.moduleTypeId,
    required this.moduleTypeName,
    required this.price,
  });

  factory Price.fromJson(Map<String, dynamic> json) {
    return Price(
      moduleTypeId: asInt(json['module_type_id']),
      moduleTypeName: asString(json['module_type_name']),
      price: asDouble(json['price']),
    );
  }
}


class StudySubject {
  final int id;
  final String name;

  StudySubject({required this.id, required this.name});

  factory StudySubject.fromJson(Map<String, dynamic> json) {
    return StudySubject(
      id: asInt(json['id']),
      name: asString(json['name']),
    );
  }
}

class ExamSubject {
  final int id;
  final int subjectId;
  final String name;
  final String role;
  final int order;
  final int questionCount;

  ExamSubject({
    required this.id,
    required this.subjectId,
    required this.name,
    required this.role,
    required this.order,
    required this.questionCount,
  });

  factory ExamSubject.fromJson(Map<String, dynamic> json) {
    return ExamSubject(
      id: asInt(json['id']),
      subjectId: asInt(json['subject_id']),
      name: asString(json['name']),
      role: asString(json['role']),
      order: asInt(json['order']),
      questionCount: asInt(json['question_count']),
    );
  }
}

class UniversityProfile {
  final int id;
  final int year;
  final int totalDurationMinutes;
  final int totalPassScore;

  UniversityProfile({
    required this.id,
    required this.year,
    required this.totalDurationMinutes,
    required this.totalPassScore,
  });

  factory UniversityProfile.fromJson(Map<String, dynamic> json) {
    return UniversityProfile(
      id: asInt(json['id']),
      year: asInt(json['year']),
      totalDurationMinutes: asInt(json['total_duration_minutes']),
      totalPassScore: asInt(json['total_pass_score']),
    );
  }
}