import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ethub/data/model/device_session_model.dart';
import '../../../domain/repository/device_session_repository.dart';
part 'device_sessions_event.dart';
part 'device_sessions_state.dart';

class DeviceSessionsBloc extends Bloc<DeviceSessionEvent, DeviceSessionState> {
  final DeviceSessionsRepository repository;

  DeviceSessionsBloc(this.repository) : super(DeviceSessionInitial()) {
    on<LoadDeviceSessions>((event, emit) async{
      emit(DeviceSessionLoading());
      try {
        final sessions = await repository.fetchDeviceSessions();
        emit(DeviceSessionLoaded(sessions));
      } catch(e) {
        emit(DeviceSessionError(e.toString()));
      }
    });
    on<LogoutFromDevice>(_onLogoutFromDevice);
  }

  Future<void> _onLogoutFromDevice(
      LogoutFromDevice event, Emitter<DeviceSessionState> emit) async {
    emit(DeviceSessionLoading());
    try {
      await repository.logoutFromDevice(event.userDeviceId);
      emit(DeviceLogoutSuccess(event.userDeviceId));
      add(LoadDeviceSessions());
    } catch (e) {
      emit(DeviceSessionError(e.toString()));
    }
  }
}
