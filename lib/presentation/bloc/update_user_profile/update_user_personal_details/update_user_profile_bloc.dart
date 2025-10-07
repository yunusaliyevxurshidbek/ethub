import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../domain/repository/update_user_profile_details.dart';
part 'update_user_profile_event.dart';
part 'update_user_profile_state.dart';

class UpdateUserProfileBloc extends Bloc<UpdateUserProfileEvent, UpdateUserProfileState> {
  final UpdateUserProfileDetailsRepository userRepositroy;

  UpdateUserProfileBloc(this.userRepositroy) : super(UpdateUserProfileInitial()) {
    on<UpdatePersonalDetails>((event, emit) async{
      emit(UpdateUserProfileLoading());

      try {
        final response = await userRepositroy.updateUserProfile(
          fullName: event.fullName,
          phoneNumber: event.phoneNumber,
          dateOfBirth: event.dateOfBirth,
        );
        emit(UpdateUserProfileSuccess(response.data));
      } catch(e) {
        emit(UpdateUserProfileFailure(e.toString()));
      }
    });
  }
}
