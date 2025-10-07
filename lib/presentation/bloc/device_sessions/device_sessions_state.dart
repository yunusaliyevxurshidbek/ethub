part of 'device_sessions_bloc.dart';

abstract class DeviceSessionState extends Equatable {
  const DeviceSessionState();

  @override
  List<Object?> get props => [];
}

class DeviceSessionInitial extends DeviceSessionState {}

class DeviceSessionLoading extends DeviceSessionState {}

class DeviceSessionLoaded extends DeviceSessionState {
  final List<DeviceSessionModel> sessions;

  const DeviceSessionLoaded(this.sessions);

  @override
  List<Object?> get props => [sessions];
}

class DeviceSessionError extends DeviceSessionState {
  final String message;

  const DeviceSessionError(this.message);

  @override
  List<Object?> get props => [message];
}

class DeviceLogoutSuccess extends DeviceSessionState {
  final String userDeviceId;

  const DeviceLogoutSuccess(this.userDeviceId);

  @override
  List<Object?> get props => [userDeviceId];
}