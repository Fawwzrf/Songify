import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class LibraryView extends StatelessWidget {
  const LibraryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Library'),
        backgroundColor: Get.theme.scaffoldBackgroundColor,
      ),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.music_video),
            title: Text('Playlist Saya ${index + 1}'),
            subtitle: Text('${index + 3} lagu'),
            onTap: () => Get.toNamed(Routes.playlistDetail),
          );
        },
      ),
    );
  }
}
