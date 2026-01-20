class BudgetModel {
  final String category;
  final int limit;
  int spent;

  BudgetModel({
    required this.category,
    required this.limit,
    this.spent = 0,
  });
}
