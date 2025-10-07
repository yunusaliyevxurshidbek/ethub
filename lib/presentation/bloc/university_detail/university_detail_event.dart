part of 'university_detail_bloc.dart';

abstract class UniversityDetailEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadUniversityDetail extends UniversityDetailEvent {
  final int universityId;

  LoadUniversityDetail(this.universityId);

  @override
  List<Object?> get props => [universityId];
}

