import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ethub/data/model/profile/get_user_profile_detail_model.dart';
import 'package:ethub/domain/repository/get_user_profile_repository.dart';
part 'user_profile_event.dart';
part 'user_profile_state.dart';

class UserProfileBloc extends Bloc<UserProfileEvent, UserProfileState> {
  final GetUserProfileDetailsRepository userProfileDetailsRepository;

  UserProfileBloc(this.userProfileDetailsRepository) : super(UserProfileInitial()) {
    on<FetchUserProfileDetails>((event, emit) async{
      emit(UserProfileLoading());

      try {
        final profile = await userProfileDetailsRepository.getUserProfileDetails();
        emit(UserProfileLoaded(profile));
      } catch(e) {
        emit(UserProfileError(e.toString()));
      }
    });
  }
}
