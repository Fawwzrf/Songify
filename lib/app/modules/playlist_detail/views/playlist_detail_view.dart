import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class PlaylistDetailView extends StatelessWidget {
  const PlaylistDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250.0,
            pinned: true,
            backgroundColor: Get.theme.colorScheme.surface,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text(
                'Judul Playlist Keren',
                style: TextStyle(color: Colors.white),
              ),
              centerTitle: false,
              background: Image.network(
                "https://picsum.photos/600/600?random=1",
                fit: BoxFit.cover,
                color: Colors.black.withAlpha(77),
                colorBlendMode: BlendMode.darken,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  const CircleAvatar(child: Icon(Icons.person)),
                  const SizedBox(width: 8),
                  Text('Dibuat oleh User', style: Get.textTheme.bodyMedium),
                  const Spacer(),
                  ElevatedButton.icon(
                    onPressed: () => Get.toNamed(Routes.nowPlaying),
                    icon: const Icon(Icons.play_arrow),
                    label: const Text('Putar'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Get.theme.colorScheme.primary,
                      foregroundColor: Colors.black,
                      shape: const StadiumBorder(),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverList.builder(
            itemCount: 20,
            itemBuilder: (context, index) {
              return ListTile(
                leading: Text("${index + 1}", style: Get.textTheme.bodyMedium),
                title: Text("Judul Lagu Keren ${index + 1}"),
                subtitle: const Text("Nama Artis"),
                trailing: const Icon(Icons.more_vert),
                onTap: () => Get.toNamed(Routes.nowPlaying),
              );
            },
          ),
        ],
      ),
    );
  }
}
