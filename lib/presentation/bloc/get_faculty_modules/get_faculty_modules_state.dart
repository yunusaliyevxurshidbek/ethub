part of 'get_faculty_modules_bloc.dart';

abstract class FacultyModulesState extends Equatable {
  const FacultyModulesState();

  @override
  List<Object?> get props => [];
}

class FacultyModulesInitial extends FacultyModulesState {}

class FacultyModulesLoading extends FacultyModulesState {}

class FacultyModulesLoaded extends FacultyModulesState {
  final FacultyModulesResponse response;
  const FacultyModulesLoaded(this.response);

  @override
  List<Object?> get props => [response];
}


class FacultyModulesError extends FacultyModulesState {
  final String message;
  const FacultyModulesError(this.message);

  @override
  List<Object?> get props => [message];
}

