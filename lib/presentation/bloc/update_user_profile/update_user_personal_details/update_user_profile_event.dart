part of 'update_user_profile_bloc.dart';

abstract class UpdateUserProfileEvent {
  const UpdateUserProfileEvent();

  List<Object?> get props => [];
}

class UpdatePersonalDetails extends UpdateUserProfileEvent {
  final String? fullName;
  final String? phoneNumber;
  final String? dateOfBirth;

  UpdatePersonalDetails({this.fullName, this.phoneNumber, this.dateOfBirth});

  @override
  List<Object?> get props => [fullName, phoneNumber, dateOfBirth];
}
