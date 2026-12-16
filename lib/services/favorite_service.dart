import 'package:flutter/foundation.dart';
import '../models/meal.dart';

// Menyimpan daftar resep favorit selama aplikasi berjalan.
// ValueNotifier membuat halaman yang "mendengarkan" ikut berubah
// otomatis saat favorit ditambah atau dihapus.
class FavoriteService {
  static final ValueNotifier<List<Meal>> favorites = ValueNotifier([]);

  // Cek apakah resep sudah ada di favorit
  static bool isFavorite(String id) {
    return favorites.value.any((m) => m.id == id);
  }

  // Tambah kalau belum ada, hapus kalau sudah ada
  static void toggle(Meal meal) {
    final list = List<Meal>.from(favorites.value);
    if (isFavorite(meal.id)) {
      list.removeWhere((m) => m.id == meal.id);
    } else {
      list.add(meal);
    }
    favorites.value = list; // list baru supaya listener diberi tahu
  }
}
