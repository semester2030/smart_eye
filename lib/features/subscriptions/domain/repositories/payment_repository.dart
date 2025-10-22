import '../entities/payment_entity.dart';
import '../entities/transaction_entity.dart';

abstract class PaymentRepository {
  Future<List<TransactionEntity>> getTransactionHistory();
  Future<PaymentEntity> processPayment(double amount, String method);
} 