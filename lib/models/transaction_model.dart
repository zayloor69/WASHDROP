enum TransactionType { topup, payment }

class TransactionModel {
  final String id;
  final String title;
  final DateTime date;
  final double amount;
  final TransactionType type;

  TransactionModel({
    required this.id,
    required this.title,
    required this.date,
    required this.amount,
    required this.type,
  });
}
