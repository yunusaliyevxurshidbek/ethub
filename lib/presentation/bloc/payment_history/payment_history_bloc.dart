import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/repository/user_payment_history_repository.dart';
import 'payment_history_event.dart';
import 'payment_history_state.dart';


class PaymentHistoryBloc extends Bloc<PaymentHistoryEvent, PaymentHistoryState> {
  final UserPaymentHistoryRepository repository;

  PaymentHistoryBloc({required this.repository})
      : super(const PaymentHistoryState()) {
    on<PaymentHistoryFetched>(_onFetched);
    on<PaymentHistoryLoadMore>(_onLoadMore);
    on<PaymentHistoryRefreshed>(_onRefreshed);
    on<PaymentHistoryFilterApplied>(_onFilterApplied);
  }

  Future<void> _onFetched(
      PaymentHistoryFetched event,
      Emitter<PaymentHistoryState> emit,
      ) async {
    // initial fetch
    emit(state.copyWith(
      isLoading: true,
      error: null,
      limit: event.limit,
      appliedFromDate: event.fromDate,
      appliedToDate: event.toDate,
      appliedName: event.name,
    ));

    try {
      final result = await repository.getPaymentHistory(
        cursor: 0,
        limit: event.limit,
        fromDate: event.fromDate,
        toDate: event.toDate,
        name: event.name,
      );

      emit(state.copyWith(
        isLoading: false,
        payments: result.payments,
        totalPreparedAmount: result.totalPreparedAmount,
        totalFailedAmount: result.totalFailedAmount,
        totalCompletedAmount: result.totalCompletedAmount,
        totalAmount: result.totalAmount,
        nextCursor: result.nextCursor,
        hasNext: result.hasNext,
        error: null,
      ));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> _onLoadMore(
      PaymentHistoryLoadMore event,
      Emitter<PaymentHistoryState> emit,
      ) async {
    if (state.isLoadingMore || state.isLoading || !state.hasNext) return;

    emit(state.copyWith(isLoadingMore: true, error: null));
    try {
      final result = await repository.getPaymentHistory(
        cursor: state.nextCursor,
        limit: state.limit,
        fromDate: state.appliedFromDate,
        toDate: state.appliedToDate,
        name: state.appliedName,
      );

      emit(state.copyWith(
        isLoadingMore: false,
        payments: [...state.payments, ...result.payments],
        totalPreparedAmount: result.totalPreparedAmount,
        totalFailedAmount: result.totalFailedAmount,
        totalCompletedAmount: result.totalCompletedAmount,
        totalAmount: result.totalAmount,
        nextCursor: result.nextCursor,
        hasNext: result.hasNext,
        error: null,
      ));
    } catch (e) {
      emit(state.copyWith(isLoadingMore: false, error: e.toString()));
    }
  }

  Future<void> _onRefreshed(
      PaymentHistoryRefreshed event,
      Emitter<PaymentHistoryState> emit,
      ) async {
    // filterlar saqlangan – o‘sha holatda 0-cursordan qayta olamiz
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final result = await repository.getPaymentHistory(
        cursor: 0,
        limit: state.limit,
        fromDate: state.appliedFromDate,
        toDate: state.appliedToDate,
        name: state.appliedName,
      );

      emit(state.copyWith(
        isLoading: false,
        payments: result.payments,
        totalPreparedAmount: result.totalPreparedAmount,
        totalFailedAmount: result.totalFailedAmount,
        totalCompletedAmount: result.totalCompletedAmount,
        totalAmount: result.totalAmount,
        nextCursor: result.nextCursor,
        hasNext: result.hasNext,
        error: null,
      ));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> _onFilterApplied(
      PaymentHistoryFilterApplied event,
      Emitter<PaymentHistoryState> emit,
      ) async {
    // filterlarni qo‘llab, boshidan yuklaymiz
    emit(state.copyWith(
      isLoading: true,
      error: null,
      appliedFromDate: event.fromDate,
      appliedToDate: event.toDate,
      appliedName: event.name,
      limit: event.limit,
    ));

    try {
      final result = await repository.getPaymentHistory(
        cursor: 0,
        limit: event.limit,
        fromDate: event.fromDate,
        toDate: event.toDate,
        name: event.name,
      );

      emit(state.copyWith(
        isLoading: false,
        payments: result.payments,
        totalPreparedAmount: result.totalPreparedAmount,
        totalFailedAmount: result.totalFailedAmount,
        totalCompletedAmount: result.totalCompletedAmount,
        totalAmount: result.totalAmount,
        nextCursor: result.nextCursor,
        hasNext: result.hasNext,
        error: null,
      ));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }
}
