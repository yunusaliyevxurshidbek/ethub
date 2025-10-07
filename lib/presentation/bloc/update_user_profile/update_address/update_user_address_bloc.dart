import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ethub/domain/repository/update_user_profile_details.dart';
part 'update_user_address_event.dart';
part 'update_user_address_state.dart';

class UpdateUserAddressBloc extends Bloc<UpdateUserAddressEvent, UpdateUserAddressState> {
  final UpdateUserProfileDetailsRepository userRepository;

  UpdateUserAddressBloc(this.userRepository) : super(UpdateUserAddressInitial()) {
    on<UpdateAddress>((event, emit) async {
      emit(UpdateUserAddressLoading());

      try {
        final response = await userRepository.updateUserProfile(
          regionId: event.region_id,
          districtId: event.district_id,
          address: event.address,
        );

        emit(UpdateUserAddressSuccess(response.data));
      } catch(e) {
        emit(UpdateUserAddressFailure(e.toString()));
      }
    });
  }
}
