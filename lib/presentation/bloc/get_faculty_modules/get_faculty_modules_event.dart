part of 'get_faculty_modules_bloc.dart';

abstract class FacultyModulesEvent extends Equatable {
  const FacultyModulesEvent();

  @override
  List<Object?> get props => [];
}

class LoadFacultyModules extends FacultyModulesEvent {
  final int universityFacultyId;
  final int? moduleId;
  final int? programId;
  final String? programName;
  final String? moduleTypeName;
  final String? language;
  final String? orderBy;

  const LoadFacultyModules({
    required this.universityFacultyId,
    this.moduleId,
    this.programId,
    this.programName,
    this.moduleTypeName,
    this.language,
    this.orderBy,
  });

  @override
  List<Object?> get props => [
    universityFacultyId,
    moduleId,
    programId,
    programName,
    moduleTypeName,
    language,
    orderBy,
  ];
}