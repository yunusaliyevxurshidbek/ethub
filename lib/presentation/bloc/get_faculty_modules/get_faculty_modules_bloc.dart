import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/model/faculty_modules_model.dart';
import '../../../domain/repository/get_faculty_modules_repository.dart';
part 'get_faculty_modules_event.dart';
part 'get_faculty_modules_state.dart';


class FacultyModulesBloc extends Bloc<FacultyModulesEvent, FacultyModulesState> {
  final GetFacultyModulesRepository repository;

  FacultyModulesBloc(this.repository) : super(FacultyModulesInitial()) {
    on<LoadFacultyModules>((event, emit) async {
      emit(FacultyModulesLoading());
      try {
        final data = await repository.getFacultyModules(
          universityFacultyId: event.universityFacultyId,
          moduleId: event.moduleId,
          programId: event.programId,
          programName: event.programName,
          moduleTypeName: event.moduleTypeName,
          language: event.language,
          orderBy: event.orderBy,
        );
        emit(FacultyModulesLoaded(data));
      } catch (e) {
        emit(FacultyModulesError(e.toString()));
      }
    });
  }
}

