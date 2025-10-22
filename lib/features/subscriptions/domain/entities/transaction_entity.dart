class TransactionEntity {
  final String id;
  final String description;
  final double amount;
  final DateTime date;
  final String type; // دفع/استرداد/اشتراك
  final String status;

  TransactionEntity({
    required this.id,
    required this.description,
    required this.amount,
    required this.date,
    required this.type,
    required this.status,
  });
}
