class CategoryManager {
  // Daftar kategori awal
  final List<String> _categories = ['Makanan', 'Transportasi', 'Tagihan'];

  // Tambahkan kategori baru (jika belum ada dan tidak kosong)
  void addCategory(String category) {
    if (category.isNotEmpty && !_categories.contains(category)) {
      _categories.add(category);
      print('Kategori "$category" berhasil ditambahkan.');
    } else {
      print('Kategori "$category" sudah ada atau tidak valid.');
    }
  }

  // Hapus kategori (jika ditemukan)
  void removeCategory(String category) {
    if (_categories.remove(category)) {
      print('Kategori "$category" dihapus.');
    } else {
      print('Kategori "$category" tidak ditemukan.');
    }
  }

  // Dapatkan daftar kategori (tidak bisa diubah dari luar)
  List<String> get allCategories => List.unmodifiable(_categories);
}

void main() {
  // Buat instance manager
  final manager = CategoryManager();

  // Lihat daftar awal
  print('Kategori awal: ${manager.allCategories}');

  // Tambah kategori baru
  manager.addCategory('Hiburan');
  manager.addCategory('Belanja');

  // Coba tambah kategori yang sudah ada
  manager.addCategory('Makanan');

  // Lihat daftar setelah ditambah
  print('Setelah tambah: ${manager.allCategories}');

  // Hapus kategori
  manager.removeCategory('Tagihan');
  manager.removeCategory('TidakAda'); // contoh kategori yang tidak ada

  // Lihat daftar akhir
  print('Kategori akhir: ${manager.allCategories}');
}
