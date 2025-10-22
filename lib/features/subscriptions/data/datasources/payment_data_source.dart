import '../models/payment_model.dart';
import '../models/transaction_model.dart';
import 'dart:math';

abstract class PaymentDataSource {
  Future<List<TransactionModel>> fetchTransactionHistory();
  Future<PaymentModel> processPayment(double amount, String method);
}

class PaymentDataSourceImpl implements PaymentDataSource {
  @override
  Future<List<TransactionModel>> fetchTransactionHistory() async {
    await Future.delayed(const Duration(seconds: 1));
    final now = DateTime.now();
    final random = Random();
    final types = ['دفع', 'استرداد', 'اشتراك'];
    final statusList = ['ناجحة', 'مرفوضة', 'قيد التنفيذ'];
    return List.generate(20, (i) {
      final type = types[random.nextInt(types.length)];
      final status = statusList[random.nextInt(statusList.length)];
      return TransactionModel(
        id: (i + 1).toString(),
        description: type == 'دفع'
            ? 'دفع اشتراك شهري'
            : type == 'استرداد'
                ? 'استرداد مبلغ'
                : 'تجديد اشتراك سنوي',
        amount: double.parse((random.nextDouble() * 500 + 50).toStringAsFixed(2)),
        date: now.subtract(Duration(days: i, hours: random.nextInt(12))),
        type: type,
        status: status,
      );
    });
  }

  @override
  Future<PaymentModel> processPayment(double amount, String method) async {
    await Future.delayed(const Duration(seconds: 2));
    return PaymentModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      amount: amount,
      method: method,
      date: DateTime.now(),
      status: 'ناجحة',
    );
  }
}
