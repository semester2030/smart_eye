import '../repositories/payment_repository.dart';
import '../entities/payment_entity.dart';

class ProcessPaymentUseCase {
  final PaymentRepository repository;
  ProcessPaymentUseCase(this.repository);

  Future<PaymentEntity> call(double amount, String method) async {
    return await repository.processPayment(amount, method);
  }
}
