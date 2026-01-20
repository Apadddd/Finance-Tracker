import 'transaction_model.dart';
import 'budget_model.dart';

class UserModel {
  final String id;
  final String username;
  final String email;
  final String password;
  final DateTime createdAt;
  
  // Data spesifik per user
  List<TransactionModel> transactions;
  List<BudgetModel> budgets;

  UserModel({
    required this.id,
    required this.username,
    required this.email,
    required this.password,
    required this.createdAt,
    List<TransactionModel>? transactions,
    List<BudgetModel>? budgets,
  })  : transactions = transactions ?? [],
        budgets = budgets ?? [
          BudgetModel(category: 'Makan', limit: 500000),
          BudgetModel(category: 'Transport', limit: 300000),
          BudgetModel(category: 'Hiburan', limit: 200000),
        ];
}
