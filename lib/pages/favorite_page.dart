import 'package:flutter/material.dart';
import '../constants.dart';
import '../models/meal.dart';
import '../services/favorite_service.dart';
import '../widgets/app_drawer.dart';
import '../widgets/meal_card.dart';

// Halaman daftar resep yang disimpan user (dengan fitur pencarian)
class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  final searchController = TextEditingController();
  String query = ''; // kata kunci pencarian

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(currentPage: 'favorite'),
      // Rebuild otomatis setiap daftar favorit berubah
      body: ValueListenableBuilder<List<Meal>>(
        valueListenable: FavoriteService.favorites,
        builder: (context, favorites, child) {
          // Saring favorit berdasarkan nama, kategori, atau asal negara
          final kata = query.toLowerCase();
          final hasil = favorites.where((m) {
            return m.name.toLowerCase().contains(kata) ||
                m.category.toLowerCase().contains(kata) ||
                m.area.toLowerCase().contains(kata);
          }).toList();

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ===== Header hijau (sama seperti Home) =====
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 50, 20, 24),
                decoration: const BoxDecoration(
                  color: hijau,
                  borderRadius:
                  BorderRadius.vertical(bottom: Radius.circular(30)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Ikon garis tiga: membuka sidebar
                    GestureDetector(
                      onTap: () => Scaffold.of(context).openDrawer(),
                      child: const Icon(Icons.menu, color: Colors.white),
                    ),
                    const SizedBox(height: 24),
                    const Text('My Favorites',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold)),
                    Text('${favorites.length} resep tersimpan',
                        style: const TextStyle(color: Colors.white70)),
                    const SizedBox(height: 16),

                    // Kotak pencarian favorit
                    TextField(
                      controller: searchController,
                      onChanged: (text) => setState(() => query = text),
                      decoration: InputDecoration(
                        hintText: 'Search favorites',
                        hintStyle: const TextStyle(color: Colors.grey),
                        prefixIcon: const Icon(Icons.search, color: Colors.grey),
                        // Tombol hapus teks, muncul kalau sedang mencari
                        suffixIcon: query.isEmpty
                            ? null
                            : IconButton(
                          icon: const Icon(Icons.close,
                              color: Colors.grey),
                          onPressed: () {
                            searchController.clear();
                            setState(() => query = '');
                          },
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.all(14),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // ===== Isi halaman =====
              Expanded(child: isiHalaman(favorites, hasil)),
            ],
          );
        },
      ),
    );
  }

  // Menentukan isi: kosong, tidak ditemukan, atau daftar resep
  Widget isiHalaman(List<Meal> favorites, List<Meal> hasil) {
    // 1. Belum ada favorit sama sekali
    if (favorites.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.favorite_border, size: 64, color: hijau),
              SizedBox(height: 12),
              Text('Belum ada resep favorit',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              SizedBox(height: 4),
              Text(
                'Tekan ikon hati di halaman detail resep untuk menyimpannya di sini.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      );
    }

    // 2. Ada favorit, tapi tidak cocok dengan pencarian
    if (hasil.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Text(
            'Tidak ada resep "$query" di favoritmu',
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.grey),
          ),
        ),
      );
    }

    // 3. Tampilkan hasil dalam bentuk grid
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(query.isEmpty ? 'Saved Recipes' : 'Search Results',
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              Text('${hasil.length} recipes',
                  style: const TextStyle(color: Colors.grey)),
            ],
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.8,
            ),
            itemCount: hasil.length,
            itemBuilder: (context, index) => MealCard(meal: hasil[index]),
          ),
        ),
      ],
    );
  }
}