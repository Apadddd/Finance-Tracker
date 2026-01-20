class TransactionModel {
  final String title;
  final int amount;
  final DateTime date;
  final bool isIncome;
  final String category;

  TransactionModel({
    required this.title,
    required this.amount,
    required this.date,
    required this.isIncome,
    required this.category,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'amount': amount,
      'isIncome': isIncome,
      'date': date.toIso8601String(),
    };
  }

  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      title: map['title'],
      amount: map['amount'],
      isIncome: map['isIncome'],
      date: DateTime.parse(map['date']),
      category: map['category'],
    );
  }
}
