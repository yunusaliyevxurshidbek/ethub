import 'package:equatable/equatable.dart';

abstract class PaymentHistoryEvent extends Equatable {
  const PaymentHistoryEvent();
  @override
  List<Object?> get props => [];
}

/// Dastlabki yuklash (cursor=0 bilan)
class PaymentHistoryFetched extends PaymentHistoryEvent {
  final int limit;
  final String? fromDate;
  final String? toDate;
  final String? name;

  const PaymentHistoryFetched({
    this.limit = 20,
    this.fromDate,
    this.toDate,
    this.name,
  });

  @override
  List<Object?> get props => [limit, fromDate, toDate, name];
}

/// Qo‘shimcha yuklash (hasNext true bo‘lganda)
class PaymentHistoryLoadMore extends PaymentHistoryEvent {}

/// Pull-to-refresh: hamma narsani boshidan yuklaydi
class PaymentHistoryRefreshed extends PaymentHistoryEvent {}

/// Filterni qo‘llash / qidiruv (name yoki sanalar o‘zgarganda)
class PaymentHistoryFilterApplied extends PaymentHistoryEvent {
  final String? fromDate;
  final String? toDate;
  final String? name;
  final int limit;

  const PaymentHistoryFilterApplied({
    this.fromDate,
    this.toDate,
    this.name,
    this.limit = 20,
  });

  @override
  List<Object?> get props => [fromDate, toDate, name, limit];
}
