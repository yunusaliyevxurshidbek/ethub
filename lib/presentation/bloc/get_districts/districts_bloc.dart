import 'package:bloc/bloc.dart';
import 'package:ethub/domain/repository/get_districts_repository.dart';
import 'districts_event.dart';
import 'districts_state.dart';


class DistrictsBloc extends Bloc<DistrictEvent, DistrictState> {
  final GetDistrictRepository districtsRepository;
  DistrictsBloc(this.districtsRepository) : super(DistrictInitial()) {
    on<LoadDistricts>((event, emit) async{
      emit(DistrictLoading());
      try {
        final districts = await districtsRepository.getDistricts(event.regionId);
        emit(DistrictLoaded(districts));
      }catch (e) {
        emit(DistrictError(e.toString()));
      }
    });
  }
}
