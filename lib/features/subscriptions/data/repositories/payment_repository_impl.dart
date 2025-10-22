import '../../domain/entities/payment_entity.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../domain/repositories/payment_repository.dart';
import '../datasources/payment_data_source.dart';
import '../models/payment_model.dart';
import '../models/transaction_model.dart';

class PaymentRepositoryImpl implements PaymentRepository {
  final PaymentDataSource dataSource;

  PaymentRepositoryImpl(this.dataSource);

  @override
  Future<List<TransactionEntity>> getTransactionHistory() async {
    final models = await dataSource.fetchTransactionHistory();
    return models.map(_mapTransactionModelToEntity).toList();
  }

  @override
  Future<PaymentEntity> processPayment(double amount, String method) async {
    final model = await dataSource.processPayment(amount, method);
    return _mapPaymentModelToEntity(model);
  }

  TransactionEntity _mapTransactionModelToEntity(TransactionModel model) {
    return TransactionEntity(
      id: model.id,
      description: model.description,
      amount: model.amount,
      date: model.date,
      type: model.type,
      status: model.status,
    );
  }

  PaymentEntity _mapPaymentModelToEntity(PaymentModel model) {
    return PaymentEntity(
      id: model.id,
      amount: model.amount,
      method: model.method,
      date: model.date,
      status: model.status,
    );
  }
} 