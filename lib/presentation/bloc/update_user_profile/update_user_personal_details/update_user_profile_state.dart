part of 'update_user_profile_bloc.dart';

abstract class UpdateUserProfileState extends Equatable {
  const UpdateUserProfileState();

  @override
  List<Object?> get props => [];
}

class UpdateUserProfileInitial extends UpdateUserProfileState {}

class UpdateUserProfileLoading extends UpdateUserProfileState {}

class UpdateUserProfileSuccess extends UpdateUserProfileState {
  final dynamic data;

  const UpdateUserProfileSuccess(this.data);

  @override
  List<Object?> get props => [data];
}

class UpdateUserProfileFailure extends UpdateUserProfileState {
  final String message;

  const UpdateUserProfileFailure(this.message);

  @override
  List<Object?> get props => [message];
}
