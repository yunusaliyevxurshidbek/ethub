import 'package:bloc/bloc.dart';
import 'package:ethub/core/services/log_service.dart';
import 'package:ethub/domain/repository/get_regions_repository.dart';
import 'package:ethub/presentation/bloc/get_regions/region_event.dart';
import 'package:ethub/presentation/bloc/get_regions/region_state.dart';

class RegionBloc extends Bloc<RegionEvent, RegionState> {
  final GetRegionsRepository regionsRepository;

  RegionBloc(this.regionsRepository) : super(RegionInitial()) {
    on<LoadRegions>((event, emit) async {
      emit(RegionLoading());
      try {
        final regions = await regionsRepository.getRegions();
        emit(RegionLoaded(regions));
      } catch (e) {
        LogService.e("Error: $e");
      }
    });
  }
}