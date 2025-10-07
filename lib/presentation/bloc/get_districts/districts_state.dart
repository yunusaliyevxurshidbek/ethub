import 'package:equatable/equatable.dart';
import 'package:ethub/data/model/region_state_school/district_model.dart';

abstract class DistrictState extends Equatable {
  @override
  List<Object?> get props => [];
}

class DistrictInitial extends DistrictState {}

class DistrictLoading extends DistrictState {}

class DistrictLoaded extends DistrictState {
  final List<DistrictModel> districts;

  DistrictLoaded(this.districts);

  @override
  List<Object?> get props => [districts];
}

class DistrictError extends DistrictState {
  final String error;

  DistrictError(this.error);

  @override
  List<Object?> get props => [error];
}