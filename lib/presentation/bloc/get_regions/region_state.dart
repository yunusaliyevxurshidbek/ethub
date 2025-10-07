import 'package:equatable/equatable.dart';
import 'package:ethub/data/model/region_state_school/region_model.dart';

abstract class RegionState extends Equatable {
  @override
  List<Object?> get props => [];
}

class RegionInitial extends RegionState {}

class RegionLoading extends RegionState {}

class RegionLoaded extends RegionState {
  final List<Region> regions;

  RegionLoaded(this.regions);

  @override
  List<Object?> get props => [regions];
}

class RegionError extends RegionState {
  final String error;

  RegionError(this.error);

  @override
  List<Object?> get props => [error];
}