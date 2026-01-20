import 'package:flutter/material.dart';
import '../data/transaction_data.dart';
import '../models/budget_model.dart';
import '../data/auth_data.dart';

class BudgetPage extends StatefulWidget {
  const BudgetPage({super.key});

  @override
  State<BudgetPage> createState() => _BudgetPageState();
}

class _BudgetPageState extends State<BudgetPage> {
  final categoryController = TextEditingController();
  final limitController = TextEditingController();

  void _showAddBudgetDialog() {
    categoryController.clear();
    limitController.clear();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1F2E),
        title: const Text(
          'Tambah Budget Baru',
          style: TextStyle(color: Color(0xFF00D9FF)),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: categoryController,
              decoration: InputDecoration(
                hintText: 'Kategori (misal: Makan, Transport)',
                hintStyle: const TextStyle(color: Color(0xFF6B7280)),
                labelText: 'Kategori',
                labelStyle: const TextStyle(color: Color(0xFF00D9FF)),
                prefixIcon: const Icon(
                  Icons.category_rounded,
                  color: Color(0xFF00D9FF),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: limitController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'Limit budget (angka)',
                hintStyle: const TextStyle(color: Color(0xFF6B7280)),
                labelText: 'Limit',
                labelStyle: const TextStyle(color: Color(0xFF00D9FF)),
                prefixIcon: const Icon(
                  Icons.attach_money_rounded,
                  color: Color(0xFF00D9FF),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal', style: TextStyle(color: Color(0xFF9CA3AF))),
          ),
          TextButton(
            onPressed: _addBudget,
            child: const Text('Tambah', style: TextStyle(color: Color(0xFF00D9FF))),
          ),
        ],
      ),
    );
  }

  void _addBudget() {
    if (categoryController.text.isEmpty || limitController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Semua field harus diisi'),
          backgroundColor: Color(0xFFFF0080),
        ),
      );
      return;
    }

    final limit = int.tryParse(limitController.text);
    if (limit == null || limit <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Limit harus angka positif'),
          backgroundColor: Color(0xFFFF0080),
        ),
      );
      return;
    }

    setState(() {
      currentUser?.budgets.add(
        BudgetModel(
          category: categoryController.text,
          limit: limit,
        ),
      );
    });

    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Budget berhasil ditambahkan'),
        backgroundColor: Color(0xFF00D9FF),
      ),
    );
  }

  void _deleteBudget(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1A1F2E),
        title: const Text(
          'Hapus Budget?',
          style: TextStyle(color: Color(0xFFFF0080)),
        ),
        content: Text(
          'Apakah Anda yakin ingin menghapus budget "${currentUser?.budgets[index].category}"?',
          style: const TextStyle(color: Color(0xFFE5E7EB)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal', style: TextStyle(color: Color(0xFF9CA3AF))),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                currentUser?.budgets.removeAt(index);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Budget berhasil dihapus'),
                  backgroundColor: Color(0xFFFF0080),
                ),
              );
            },
            child: const Text('Hapus', style: TextStyle(color: Color(0xFFFF0080))),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.account_balance_wallet_rounded, color: Color(0xFF00D9FF)),
            SizedBox(width: 8),
            Text('Budgets', style: TextStyle(color: Color(0xFF00D9FF))),
          ],
        ),
        backgroundColor: const Color(0xFF1A1F2E),
        elevation: 0,
      ),
      body: currentUser == null || currentUser!.budgets.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.account_balance_wallet_rounded,
                    size: 64,
                    color: Color(0xFF6B7280),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Belum ada budget',
                    style: TextStyle(color: Color(0xFF9CA3AF)),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: _showAddBudgetDialog,
                    icon: const Icon(Icons.add_rounded),
                    label: const Text('Tambah Budget'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00D9FF),
                      foregroundColor: const Color(0xFF0F1419),
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: currentUser?.budgets.length ?? 0,
              itemBuilder: (context, index) {
                final budget = currentUser!.budgets[index];
                final remaining = budget.limit - budget.spent;
                final progress =
                    budget.spent / budget.limit.clamp(1, budget.limit);
                final isExceeded = remaining < 0;
                final statusColor = isExceeded
                    ? const Color(0xFFFF0080)
                    : progress >= 0.8
                        ? const Color(0xFFFFA500)
                        : const Color(0xFF00D9FF);

                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF1A1F2E),
                        Color(0xFF2A3142),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: statusColor,
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: statusColor.withOpacity(0.15),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            budget.category,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFE5E7EB),
                            ),
                          ),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: statusColor.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  isExceeded
                                      ? 'Exceeded'
                                      : progress >= 0.8
                                          ? 'Warning'
                                          : 'Safe',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: statusColor,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              GestureDetector(
                                onTap: () => _deleteBudget(index),
                                child: Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFF0080).withOpacity(0.15),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: const Icon(
                                    Icons.delete_rounded,
                                    color: Color(0xFFFF0080),
                                    size: 18,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: progress.clamp(0.0, 1.0),
                          minHeight: 8,
                          backgroundColor: const Color(0xFF2A3142),
                          valueColor: AlwaysStoppedAnimation<Color>(statusColor),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Spent',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF9CA3AF),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Rp ${budget.spent}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFFE5E7EB),
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Text(
                                'Limit',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF9CA3AF),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Rp ${budget.limit}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFFE5E7EB),
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              const Text(
                                'Remaining',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF9CA3AF),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Rp $remaining',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: isExceeded
                                      ? const Color(0xFFFF0080)
                                      : const Color(0xFF00D9FF),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddBudgetDialog,
        backgroundColor: const Color(0xFF00D9FF),
        foregroundColor: const Color(0xFF0F1419),
        child: const Icon(Icons.add_rounded),
      ),
    );
  }

  @override
  void dispose() {
    categoryController.dispose();
    limitController.dispose();
    super.dispose();
  }
}
