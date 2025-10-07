import 'package:equatable/equatable.dart';
import '../../../data/model/payment/payment_history_model.dart';

class PaymentHistoryState extends Equatable {
  final List<PaymentInfoModel> payments;
  final String totalPreparedAmount;
  final String totalFailedAmount;
  final String totalCompletedAmount;
  final String totalAmount;

  final int nextCursor;
  final bool hasNext;

  final bool isLoading;
  final bool isLoadingMore;
  final String? error;

  final String? appliedFromDate;
  final String? appliedToDate;
  final String? appliedName;
  final int limit;

  const PaymentHistoryState({
    this.payments = const [],
    this.totalPreparedAmount = "0",
    this.totalFailedAmount = "0",
    this.totalCompletedAmount = "0",
    this.totalAmount = "0",
    this.nextCursor = 0,
    this.hasNext = false,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.error,
    this.appliedFromDate,
    this.appliedToDate,
    this.appliedName,
    this.limit = 20,
  });

  PaymentHistoryState copyWith({
    List<PaymentInfoModel>? payments,
    String? totalPreparedAmount,
    String? totalFailedAmount,
    String? totalCompletedAmount,
    String? totalAmount,
    int? nextCursor,
    bool? hasNext,
    bool? isLoading,
    bool? isLoadingMore,
    String? error,
    String? appliedFromDate,
    String? appliedToDate,
    String? appliedName,
    int? limit,
  }) {
    return PaymentHistoryState(
      payments: payments ?? this.payments,
      totalPreparedAmount: totalPreparedAmount ?? this.totalPreparedAmount,
      totalFailedAmount: totalFailedAmount ?? this.totalFailedAmount,
      totalCompletedAmount:
      totalCompletedAmount ?? this.totalCompletedAmount,
      totalAmount: totalAmount ?? this.totalAmount,
      nextCursor: nextCursor ?? this.nextCursor,
      hasNext: hasNext ?? this.hasNext,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: error,
      appliedFromDate: appliedFromDate ?? this.appliedFromDate,
      appliedToDate: appliedToDate ?? this.appliedToDate,
      appliedName: appliedName ?? this.appliedName,
      limit: limit ?? this.limit,
    );
  }

  @override
  List<Object?> get props => [
    payments,
    totalPreparedAmount,
    totalFailedAmount,
    totalCompletedAmount,
    totalAmount,
    nextCursor,
    hasNext,
    isLoading,
    isLoadingMore,
    error,
    appliedFromDate,
    appliedToDate,
    appliedName,
    limit,
  ];
}
