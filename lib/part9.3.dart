
class User {
  final String username;
  final String password;
  final Map<String, double> budgets = {};
  final Map<String, double> expenses = {};

  User(this.username, this.password);

  void setBudget(String category, double amount) {
    budgets[category] = amount;
    expenses[category] ??= 0.0;
    print('[$username] Budget untuk "$category" diset: Rp$amount');
  }

  void addExpense(String category, double amount) {
    if (!budgets.containsKey(category)) {
      print('[$username] Kategori "$category" belum punya budget!');
      return;
    }

    expenses[category] = (expenses[category] ?? 0) + amount;
    print('[$username] Pengeluaran Rp$amount ditambahkan ke "$category"');

    _checkLimit(category);
  }

  void _checkLimit(String category) {
    final spent = expenses[category] ?? 0;
    final budget = budgets[category] ?? 0;

    final percentage = (spent / budget) * 100;

    if (percentage >= 100) {
      print('⚠️ [$username] ALERT: Pengeluaran "$category" melebihi budget!');
    } else if (percentage >= 80) {
      print('⚠️ [$username] Warning: "$category" sudah ${percentage.toStringAsFixed(0)}% dari limit!');
    }
  }

  void generateReport() {
    print('\n=== Laporan Budget untuk $username ===');
    if (budgets.isEmpty) {
      print('Belum ada data budget.');
      return;
    }

    for (var category in budgets.keys) {
      final spent = expenses[category] ?? 0;
      final budget = budgets[category]!;
      final remaining = budget - spent;
      final percent = (spent / budget * 100).clamp(0, 999);

      print(
          '- $category: Terpakai Rp${spent.toStringAsFixed(2)} dari Rp${budget.toStringAsFixed(2)} (${percent.toStringAsFixed(0)}%) | Sisa Rp${remaining.toStringAsFixed(2)}');
    }
  }
}

class UserManager {
  final Map<String, User> _users = {};
  User? _loggedInUser;

  void register(String username, String password) {
    if (_users.containsKey(username)) {
      print('Username "$username" sudah terdaftar.');
      return;
    }
    _users[username] = User(username, password);
    print('User "$username" berhasil didaftarkan.');
  }

  void login(String username, String password) {
    final user = _users[username];
    if (user == null || user.password != password) {
      print('Login gagal. Username atau password salah.');
      return;
    }
    _loggedInUser = user;
    print('Login berhasil! Selamat datang, $username.');
  }

  void logout() {
    if (_loggedInUser != null) {
      print('User "${_loggedInUser!.username}" telah logout.');
      _loggedInUser = null;
    } else {
      print('Belum ada user yang login.');
    }
  }

  User? get currentUser => _loggedInUser;
}

void main() {
  final userManager = UserManager();

  userManager.register('vann', '1234');
  userManager.register('alex', 'abcd');

  userManager.login('vann', '1234');
  final vann = userManager.currentUser;
  vann?.setBudget('Makanan', 1000000);
  vann?.addExpense('Makanan', 850000);
  vann?.generateReport();

  userManager.logout();
  userManager.login('alex', 'abcd');
  final alex = userManager.currentUser;
  alex?.setBudget('Transportasi', 500000);
  alex?.addExpense('Transportasi', 550000);
  alex?.generateReport();
}
