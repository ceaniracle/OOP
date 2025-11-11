// 🔹 Kelas abstrak dasar untuk metode pembayaran
abstract class PaymentMethod {
  String get name;
  String get icon;

  void processPayment(double amount);

  void showReceipt(double amount) {
    print('✅ Pembayaran sebesar ' +
        '\$' +
        amount.toStringAsFixed(2) +
        ' berhasil dengan $name');
  }
}

// 🔹 Interface Refundable
abstract class Refundable {
  bool canRefund();
  void processRefund(double amount);
}

// 🔹 Kelas CreditCard yang bisa refund
class CreditCard extends PaymentMethod implements Refundable {
  final String cardNumber;
  final String cardHolder;
  final List<double> transactions = [];

  CreditCard({
    required this.cardNumber,
    required this.cardHolder,
  });

  @override
  String get name => 'Kartu Kredit';

  @override
  String get icon => '💳';

  @override
  void processPayment(double amount) {
    transactions.add(amount);
    print('$icon Mendebet ' + '\$' + amount.toStringAsFixed(2));
    showReceipt(amount);
  }

  @override
  bool canRefund() {
    return transactions.isNotEmpty;
  }

  @override
  void processRefund(double amount) {
    if (!canRefund()) {
      print('❌ Tidak ada transaksi untuk direfund');
      return;
    }

    print('🔄 Memproses refund ' + '\$' + amount.toStringAsFixed(2));
    print('   Refund akan muncul dalam 3-5 hari kerja');
    transactions.add(-amount); // Nilai negatif = refund
  }
}

// 🔹 Kelas Cash (tidak bisa refund)
class Cash extends PaymentMethod {
  @override
  String get name => 'Tunai';

  @override
  String get icon => '💵';

  @override
  void processPayment(double amount) {
    print('$icon Pembayaran tunai: ' + '\$' + amount.toStringAsFixed(2));
    showReceipt(amount);
  }
}

// 🔹 Fungsi utama
void main() {
  var card = CreditCard(
    cardNumber: '4532123456789012',
    cardHolder: 'John Doe',
  );

  var cash = Cash();

  // Bayar pakai kartu kredit
  card.processPayment(100.0);

  // Bisa refund kartu kredit
  if (card is Refundable) {
    card.processRefund(50.0);
  }

  // Bayar pakai tunai
  cash.processPayment(50.0);

  // Tidak bisa refund tunai
  if (cash is Refundable) {
    card.processRefund(25.0);
  } else {
    print('❌ Pembayaran tunai tidak dapat direfund');
  }
}
