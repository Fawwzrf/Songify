import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  final List<Map<String, dynamic>> genres = const [
    {'title': 'Pop', 'color': Colors.blue},
    {'title': 'Rock', 'color': Colors.red},
    {'title': 'Jazz', 'color': Colors.purple},
    {'title': 'Hip-Hop', 'color': Colors.orange},
    {'title': 'Klasik', 'color': Colors.indigo},
    {'title': 'Electronic', 'color': Colors.teal},
    {'title': 'RnB', 'color': Colors.pink},
    {'title': 'Reggae', 'color': Colors.green},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cari'),
        backgroundColor: Get.theme.scaffoldBackgroundColor,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Artis, lagu, atau podcast',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Get.theme.colorScheme.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 24),

            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 16 / 7,
                ),
                itemCount: genres.length,
                itemBuilder: (context, index) {
                  return Card(
                    color: genres[index]['color'],
                    child: Center(
                      child: Text(
                        genres[index]['title'],
                        style: Get.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
