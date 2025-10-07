import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/model/faculty_model.dart';
import '../../../domain/repository/university_detail_repository.dart';
part 'university_detail_event.dart';
part 'university_detail_state.dart';

class UniversityDetailBloc extends Bloc<UniversityDetailEvent, UniversityDetailState> {
  final UniversityDetailRepository repository;

  UniversityDetailBloc(this.repository) : super(UniversityDetailInitial()) {
    on<LoadUniversityDetail>((event, emit) async {
      emit(UniversityDetailLoading());
      try {
        final data = await repository.fetchUniversityDetail(event.universityId);
        emit(UniversityDetailLoaded(data));
      } catch (e) {
        emit(UniversityDetailError(e.toString()));
      }
    });
  }
}
