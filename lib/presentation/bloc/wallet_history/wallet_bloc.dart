import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ethub/domain/repository/wallet_repository.dart';
import '../../../data/model/wallet_user_model.dart';
part 'wallet_event.dart';
part 'wallet_state.dart';

class WalletBloc extends Bloc<WalletEvent, WalletState> {
  final WalletRepository repository;

  WalletBloc(this.repository) : super(WalletInitial()) {
    on<LoadWalletHistory>((event, emit) async {
      emit(WalletLoading());
      try {
        final data = await repository.getWalletHistory(
          cursor: event.cursor,
          limit: event.limit,
          fromDateTime: event.fromDateTime,
          toDateTime: event.toDateTime,
          name: event.name,
        );
        emit(WalletLoaded(data));
      } catch (e) {
        emit(WalletError(e.toString()));
      }
    });
  }
}
