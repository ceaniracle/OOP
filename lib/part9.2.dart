class BudgetManager {
  // Menyimpan budget per kategori
  final Map<String, double> _budgets = {};

  // Menyimpan total pengeluaran per kategori
  final Map<String, double> _expenses = {};

  // Menetapkan budget untuk kategori tertentu
  void setBudget(String category, double amount) {
    if (amount <= 0) {
      print('Budget harus lebih dari 0!');
      return;
    }
    _budgets[category] = amount;
    _expenses[category] ??= 0.0;
    print('Budget untuk "$category" diset: Rp${amount.toStringAsFixed(2)}');
  }

  // Tambah pengeluaran ke kategori tertentu
  void addExpense(String category, double amount) {
    if (!_budgets.containsKey(category)) {
      print('Kategori "$category" belum punya budget!');
      return;
    }

    _expenses[category] = (_expenses[category] ?? 0) + amount;
    print('Pengeluaran Rp${amount.toStringAsFixed(2)} ditambahkan ke "$category"');

    _checkLimit(category);
  }

  // Cek apakah sudah mendekati limit atau melebihi
  void _checkLimit(String category) {
    final spent = _expenses[category] ?? 0;
    final budget = _budgets[category] ?? 0;

    final percentage = (spent / budget) * 100;

    if (percentage >= 100) {
      print('⚠️ ALERT: Pengeluaran "$category" telah melebihi budget!');
    } else if (percentage >= 80) {
      print('⚠️ Warning: Pengeluaran "$category" sudah mencapai ${percentage.toStringAsFixed(0)}% dari limit!');
    }
  }

  // Generate laporan ringkas
  void generateReport() {
    print('\n=== Laporan Budget Bulanan ===');
    if (_budgets.isEmpty) {
      print('Belum ada data budget.');
      return;
    }

    for (var category in _budgets.keys) {
      final budget = _budgets[category]!;
      final spent = _expenses[category] ?? 0;
      final remaining = budget - spent;
      final percent = (spent / budget * 100).clamp(0, 999);

      print(
          '- $category: Terpakai Rp${spent.toStringAsFixed(2)} dari Rp${budget.toStringAsFixed(2)} (${percent.toStringAsFixed(0)}%) | Sisa Rp${remaining.toStringAsFixed(2)}');
    }
  }
}

void main() {
  final budgetManager = BudgetManager();

  // Set budget per kategori
  budgetManager.setBudget('Makanan', 1000000);
  budgetManager.setBudget('Transportasi', 500000);

  // Tambah pengeluaran
  budgetManager.addExpense('Makanan', 200000);
  budgetManager.addExpense('Makanan', 650000);
  budgetManager.addExpense('Transportasi', 400000);
  budgetManager.addExpense('Transportasi', 150000); // Melebihi limit

  // Generate laporan akhir
  budgetManager.generateReport();
}
