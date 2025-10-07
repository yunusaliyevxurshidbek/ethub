part of 'device_sessions_bloc.dart';

abstract class DeviceSessionEvent extends Equatable {
  const DeviceSessionEvent();

  @override
  List<Object?> get props => [];
}

class LoadDeviceSessions extends DeviceSessionEvent {}

class LogoutFromDevice extends DeviceSessionEvent {
  final String userDeviceId;

  const LogoutFromDevice(this.userDeviceId);

  @override
  List<Object?> get props => [userDeviceId];
}
