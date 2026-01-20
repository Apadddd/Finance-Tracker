import 'transaction_data.dart';

Map<String, Map<String, int>> summaryByMonth() {
  Map<String, Map<String, int>> result = {};

  for (var tx in transactionList) {
    final key = '${tx.date.month}-${tx.date.year}';

    result.putIfAbsent(key, () => {
          'income': 0,
          'expense': 0,
        });

    if (tx.isIncome) {
      result[key]!['income'] =
          result[key]!['income']! + tx.amount;
    } else {
      result[key]!['expense'] =
          result[key]!['expense']! + tx.amount;
    }
  }

  return result;
}
