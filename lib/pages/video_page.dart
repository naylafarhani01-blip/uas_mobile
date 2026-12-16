import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';
import '../constants.dart';
import '../models/meal.dart';

// Halaman untuk menonton video tutorial resep dari YouTube
class VideoPage extends StatefulWidget {
  final Meal meal;
  const VideoPage({super.key, required this.meal});

  @override
  State<VideoPage> createState() => _VideoPageState();
}

class _VideoPageState extends State<VideoPage> {
  YoutubePlayerController? controller;

  @override
  void initState() {
    super.initState();
    // Ambil ID video dari link, misalnya ".../watch?v=abc123" -> "abc123"
    final videoId = YoutubePlayerController.convertUrlToId(widget.meal.youtube);
    if (videoId != null) {
      controller = YoutubePlayerController.fromVideoId(
        videoId: videoId,
        autoPlay: false,
        params: const YoutubePlayerParams(showFullscreenButton: true),
      );
    }
  }

  @override
  void dispose() {
    controller?.close(); // hentikan player saat halaman ditutup
    super.dispose();
  }

  // Cadangan: buka video di aplikasi / browser YouTube
  Future<void> bukaDiYoutube() async {
    bool berhasil;
    try {
      berhasil = await launchUrl(
        Uri.parse(widget.meal.youtube),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      berhasil = false;
    }
    if (!berhasil && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tidak bisa membuka YouTube')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('Video Tutorial',
            style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===== Pemutar video =====
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: controller != null
                  ? YoutubePlayer(controller: controller!, aspectRatio: 16 / 9)
                  : Container(
                      height: 200,
                      color: const Color(0xFFE8E8DC),
                      alignment: Alignment.center,
                      child: const Text('Video tidak dapat diputar'),
                    ),
            ),
            const SizedBox(height: 20),

            // ===== Info resep =====
            Text(widget.meal.name,
                style:
                    const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text('${widget.meal.category} • ${widget.meal.area}',
                style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFF7F6EE),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                'Ikuti video ini sambil melihat ${widget.meal.ingredients.length} '
                'bahan dan langkah-langkah di halaman resep.',
                style: const TextStyle(fontSize: 13),
              ),
            ),
            const SizedBox(height: 20),

            // ===== Tombol cadangan =====
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: bukaDiYoutube,
                icon: const Icon(Icons.open_in_new),
                label: const Text('Buka di YouTube'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: hijau,
                  side: const BorderSide(color: hijau),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
