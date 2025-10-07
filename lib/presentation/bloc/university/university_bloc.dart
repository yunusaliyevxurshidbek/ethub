import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ethub/data/model/universities_model.dart';
import '../../../domain/repository/university_repository.dart';
part 'university_event.dart';
part 'university_state.dart';

class UniversityBloc extends Bloc<UniversityEvent, UniversityState> {
  final UniversityRepository repository;

  UniversityBloc(this.repository) : super(UniversityInitial()) {
    on<LoadUniversities>((event, emit) async {
      emit(UniversityLoading());

      try {
        final data = await repository.fetchAllUniversities(
          pageSize: event.pageSize,
          nameFilter: event.nameFilter,
          programId: event.programId,
          facultyName: event.facultyName,
          category: event.category,
          isSubscribed: event.isSubscribed,
        );
        emit(UniversityLoaded(data));
      } catch (e) {
        emit(UniversityError(e.toString()));
      }
    });
  }
}

