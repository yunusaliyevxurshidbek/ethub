import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ethub/domain/repository/payment_repository.dart';
part 'payment_event.dart';
part 'payment_state.dart'; 

class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  final PaymentRepository paymentRepository;
  
  PaymentBloc(this.paymentRepository) : super(PaymentInitial()) {
    on<FillWalletEvent>((event, emit) async {
      emit(PaymentLoading());
      try {
        final url = await paymentRepository.fillWallet(event.userId, event.amount);
        emit(PaymentSuccess(url));
      } catch(e) {
        emit(PaymentFailure(e.toString()));
      }
    });
  }
}
