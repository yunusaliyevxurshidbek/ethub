part of 'university_bloc.dart';

abstract class UniversityEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadUniversities extends UniversityEvent {
  final int pageSize;
  final String? nameFilter;
  final int? programId;
  final String? facultyName;
  final String? category;
  final bool? isSubscribed;

  LoadUniversities({
    this.pageSize = 20,
    this.nameFilter,
    this.programId,
    this.facultyName,
    this.category,
    this.isSubscribed,
  });

  @override
  List<Object?> get props =>
      [pageSize, nameFilter, programId, facultyName, category, isSubscribed];
}



