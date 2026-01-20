import '../models/transaction_model.dart';
import '../models/user_model.dart';
import '../models/budget_model.dart';
import 'auth_data.dart';

// Fungsi untuk get transaksi user saat ini
List<TransactionModel> get transactionList {
  if (currentUser == null) return [];
  return currentUser!.transactions;
}

// Fungsi untuk get budget user saat ini
List<BudgetModel> get budgetList {
  if (currentUser == null) return [];
  return currentUser!.budgets;
}

void addTransaction(TransactionModel tx) {
  if (currentUser == null) return; // User harus login

  final category = detectCategory(tx.title);

  final newTx = TransactionModel(
    title: tx.title,
    amount: tx.amount,
    isIncome: tx.isIncome,
    category: category,
    date: tx.date,
  );

  currentUser!.transactions.add(newTx);

  if (!newTx.isIncome) {
    for (var budget in currentUser!.budgets) {
      if (budget.category == newTx.category) {
        budget.spent += newTx.amount;
        break;
      }
    }
  }
}


Future<void> loadTransactions() async {
  // Data dimulai kosong, user akan membuat sendiri saat login
}

int totalIncome() {
  if (currentUser == null) return 0;
  return currentUser!.transactions
      .where((tx) => tx.isIncome)
      .fold(0, (sum, tx) => sum + tx.amount);
}

int totalExpense() {
  if (currentUser == null) return 0;
  return currentUser!.transactions
      .where((tx) => !tx.isIncome)
      .fold(0, (sum, tx) => sum + tx.amount);
}

String detectCategory(String title) {
  final text = title.toLowerCase();

  if (text.contains('makan') ||
      text.contains('minum') ||
      text.contains('sarapan') ||
      text.contains('jajan')) {
    return 'Makan';
  }

  if (text.contains('transport') ||
      text.contains('bensin') ||
      text.contains('ojol') ||
      text.contains('angkot')) {
    return 'Transport';
  }

  if (text.contains('hiburan') ||
      text.contains('nonton') ||
      text.contains('game') ||
      text.contains('film')) {
    return 'Hiburan';
  }

  return 'Lainnya';
}
