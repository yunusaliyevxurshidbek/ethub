part of 'update_user_address_bloc.dart';

abstract class UpdateUserAddressState extends Equatable {
  const UpdateUserAddressState();

  @override
  List<Object?> get props => [];
}

class UpdateUserAddressInitial extends UpdateUserAddressState {}

class UpdateUserAddressLoading extends UpdateUserAddressState {}

class UpdateUserAddressSuccess extends UpdateUserAddressState {
  final dynamic data;

  const UpdateUserAddressSuccess(this.data);

  @override
  List<Object?> get props => [data];
}

class UpdateUserAddressFailure extends UpdateUserAddressState {
  final String error;

  const UpdateUserAddressFailure(this.error);

  @override
  List<Object?> get props => [error];
}