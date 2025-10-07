part of 'update_user_address_bloc.dart';

abstract class UpdateUserAddressEvent {
  const UpdateUserAddressEvent();

  List<Object?> get props => [];
}

class UpdateAddress extends UpdateUserAddressEvent {
  final int? region_id;
  final int? district_id;
  final String? address;

  UpdateAddress({this.region_id, this.district_id, this.address});

  @override
  List<Object?> get props => [region_id, district_id, address];
}
