part of 'wallet_bloc.dart';

abstract class WalletState extends Equatable {
  @override
  List<Object?> get props => [];
}

class WalletInitial extends WalletState {}

class WalletLoading extends WalletState {}

class WalletLoaded extends WalletState {
  final WalletHistory history;

  WalletLoaded(this.history);

  @override
  List<Object?> get props => [history];
}

class WalletError extends WalletState {
  final String error;

  WalletError(this.error);

  @override
  List<Object?> get props => [error];
}
