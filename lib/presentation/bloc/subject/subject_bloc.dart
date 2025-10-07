import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ethub/data/model/subject_model.dart';
import 'package:ethub/domain/repository/subject_repository.dart';
import '../../../core/services/log_service.dart';
part 'subject_event.dart';
part 'subject_state.dart';

class SubjectBloc extends Bloc<SubjectEvent, SubjectState> {
  final SubjectRepository repository;

  SubjectBloc(this.repository) : super(SubjectInitial()) {
    on<LoadSubjects>((event, emit) async {
      emit(SubjectLoading());

      try {
        final data = await repository.fetchAllSubjects(pageSize: 20);
        LogService.i("Bloc received data: ${data.length} subjects");
        emit(SubjectLoaded(data));
      } catch (e) {
        LogService.e("Bloc Error: $e");
        emit(SubjectError(e.toString()));
      }
    });
  }
}
