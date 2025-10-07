part of 'university_detail_bloc.dart';

abstract class UniversityDetailState extends Equatable {
  @override
  List<Object?> get props => [];
}

class UniversityDetailInitial extends UniversityDetailState {}

class UniversityDetailLoading extends UniversityDetailState {}

class UniversityDetailLoaded extends UniversityDetailState {
  final UniversityDetailModel university;

  UniversityDetailLoaded(this.university);

  @override
  List<Object?> get props => [university];
}

class UniversityDetailError extends UniversityDetailState {
  final String message;

  UniversityDetailError(this.message);

  @override
  List<Object?> get props => [message];
}

