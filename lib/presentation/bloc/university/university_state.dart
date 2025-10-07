part of 'university_bloc.dart';

abstract class UniversityState extends Equatable {
  @override
  List<Object?> get props => [];
}

class UniversityInitial extends UniversityState {}

class UniversityLoading extends UniversityState {}

class UniversityLoaded extends UniversityState {
  final List<UniversityModel> universities;
  UniversityLoaded(this.universities);

  @override
  List<Object?> get props => [universities];
}

class UniversityError extends UniversityState {
  final String message;
  UniversityError(this.message);
  @override
  List<Object?> get props => [message];
}

