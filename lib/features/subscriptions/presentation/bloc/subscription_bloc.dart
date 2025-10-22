import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../domain/entities/payment_entity.dart';
import '../../domain/usecases/get_transaction_history_usecase.dart';
import '../../domain/usecases/process_payment_usecase.dart';

abstract class SubscriptionEvent {}
class LoadTransactionHistory extends SubscriptionEvent {}
class MakePayment extends SubscriptionEvent {
  final double amount;
  final String method;
  MakePayment(this.amount, this.method);
}

abstract class SubscriptionState {}
class SubscriptionInitial extends SubscriptionState {}
class SubscriptionLoading extends SubscriptionState {}
class SubscriptionLoaded extends SubscriptionState {
  final List<TransactionEntity> transactions;
  SubscriptionLoaded(this.transactions);
}
class PaymentSuccess extends SubscriptionState {
  final PaymentEntity payment;
  PaymentSuccess(this.payment);
}
class SubscriptionError extends SubscriptionState {
  final String message;
  SubscriptionError(this.message);
}

class SubscriptionBloc extends Bloc<SubscriptionEvent, SubscriptionState> {
  final GetTransactionHistoryUseCase getHistory;
  final ProcessPaymentUseCase processPayment;

  SubscriptionBloc({required this.getHistory, required this.processPayment}) : super(SubscriptionInitial()) {
    on<LoadTransactionHistory>(_onLoadHistory);
    on<MakePayment>(_onMakePayment);
  }

  Future<void> _onLoadHistory(LoadTransactionHistory event, Emitter<SubscriptionState> emit) async {
    emit(SubscriptionLoading());
    try {
      final transactions = await getHistory();
      emit(SubscriptionLoaded(transactions));
    } catch (e) {
      emit(SubscriptionError(e.toString()));
    }
  }

  Future<void> _onMakePayment(MakePayment event, Emitter<SubscriptionState> emit) async {
    emit(SubscriptionLoading());
    try {
      final payment = await processPayment(event.amount, event.method);
      emit(PaymentSuccess(payment));
      add(LoadTransactionHistory());
    } catch (e) {
      emit(SubscriptionError(e.toString()));
    }
  }
} 