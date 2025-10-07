part of 'payment_bloc.dart';

abstract class PaymentEvent extends Equatable {
  const PaymentEvent();

  @override
  List<Object?> get props => [];
}

class FillWalletEvent extends PaymentEvent {
  final  int userId;
  final String amount;

  const FillWalletEvent(this.userId, this.amount);

  @override
  List<Object?> get props => [userId, amount];
}