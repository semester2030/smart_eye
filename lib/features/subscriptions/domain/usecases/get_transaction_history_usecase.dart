import '../repositories/payment_repository.dart';
import '../entities/transaction_entity.dart';

class GetTransactionHistoryUseCase {
  final PaymentRepository repository;
  GetTransactionHistoryUseCase(this.repository);

  Future<List<TransactionEntity>> call() async {
    return await repository.getTransactionHistory();
  }
}
