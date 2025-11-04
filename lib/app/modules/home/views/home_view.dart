import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Selamat Datang'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Get.theme.scaffoldBackgroundColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Bagian Baru Rilis ---
            Text(
              "Baru Rilis",
              style: Get.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 180,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 5, // Data statis
                itemBuilder: (context, index) => _buildAlbumCard(
                  "Album Rilis ${index + 1}",
                  "Artis ${index + 1}",
                  "https://picsum.photos/200/200?random=${index + 1}",
                ),
              ),
            ),
            const SizedBox(height: 32),

            // --- Bagian Rekomendasi Artis ---
            Text(
              "Rekomendasi Artis",
              style: Get.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 140,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 5, // Data statis
                itemBuilder: (context, index) => _buildArtistCard(
                  "Artis ${index + 1}",
                  "https://picsum.photos/200/200?random=${index + 10}",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget helper untuk card album
  Widget _buildAlbumCard(String title, String subtitle, String imageUrl) {
    return GestureDetector(
      // Navigasi ke Playlist Detail
      onTap: () => Get.toNamed(Routes.playlistDetail),
      child: Container(
        width: 140,
        margin: const EdgeInsets.only(right: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                imageUrl,
                height: 140,
                width: 140,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 8),
            Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
            Text(subtitle, style: Get.textTheme.bodySmall),
          ],
        ),
      ),
    );
  }

  // Widget helper untuk card artis (bulat)
  Widget _buildArtistCard(String name, String imageUrl) {
    return Container(
      width: 100,
      margin: const EdgeInsets.only(right: 16),
      child: Column(
        children: [
          CircleAvatar(radius: 50, backgroundImage: NetworkImage(imageUrl)),
          const SizedBox(height: 8),
          Text(name, maxLines: 1, overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }
}
