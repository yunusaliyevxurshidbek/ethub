import 'package:equatable/equatable.dart';

abstract class RegionEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadRegions extends RegionEvent {}