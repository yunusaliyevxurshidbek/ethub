part of 'wallet_bloc.dart';

abstract class WalletEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadWalletHistory extends WalletEvent {
  final int cursor;
  final int limit;
  final String? fromDateTime;
  final String? toDateTime;
  final String? name;

  LoadWalletHistory({
    required this.cursor,
    required this.limit,
    this.fromDateTime,
    this.toDateTime,
    this.name,
  });

  @override
  List<Object?> get props => [cursor, limit, fromDateTime, toDateTime, name];
}
