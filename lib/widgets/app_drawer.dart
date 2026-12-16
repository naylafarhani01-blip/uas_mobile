import 'package:flutter/material.dart';
import '../constants.dart';
import '../pages/favorite_page.dart';

// Sidebar yang dipakai di halaman Home dan halaman Favorit.
// currentPage dipakai untuk menandai menu yang sedang aktif.
class AppDrawer extends StatelessWidget {
  final String currentPage; // 'home' atau 'favorite'
  const AppDrawer({super.key, required this.currentPage});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Header sidebar + tombol silang untuk menutup
          Container(
            padding: const EdgeInsets.fromLTRB(20, 50, 8, 24),
            color: hijau,
            child: Row(
              children: [
                const Expanded(
                  child: Text('Resep Makanan',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold)),
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.white),
                  onPressed: () => Navigator.pop(context), // tutup sidebar
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),

          // Menu 1: Home
          ListTile(
            leading: const Icon(Icons.home, color: hijau),
            title: const Text('Home'),
            selected: currentPage == 'home',
            selectedColor: hijau,
            selectedTileColor: const Color(0xFFE8E8DC),
            onTap: () {
              Navigator.pop(context); // tutup sidebar
              if (currentPage != 'home') {
                // Kembali ke Home yang sudah ada (halaman pertama),
                // bukan membuka Home baru supaya halaman tidak menumpuk
                Navigator.popUntil(context, (route) => route.isFirst);
              }
            },
          ),

          // Menu 2: Favorit
          ListTile(
            leading: const Icon(Icons.favorite, color: hijau),
            title: const Text('My Favorites'),
            selected: currentPage == 'favorite',
            selectedColor: hijau,
            selectedTileColor: const Color(0xFFE8E8DC),
            onTap: () {
              Navigator.pop(context); // tutup sidebar
              if (currentPage != 'favorite') {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const FavoritePage()));
              }
            },
          ),
        ],
      ),
    );
  }
}