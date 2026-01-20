import '../models/budget_model.dart';

// Budget list sudah dikelola per-user di UserModel
// File ini sekarang hanya untuk referensi kategori default
final defaultBudgets = [
  BudgetModel(category: 'Makan', limit: 500000),
  BudgetModel(category: 'Transport', limit: 300000),
  BudgetModel(category: 'Hiburan', limit: 200000),
];
