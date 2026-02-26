import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'favorites_controller.dart';

class FavoritesView extends GetView<FavoritesController> {
  const FavoritesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Favoritos")),
      body: Obx(() {
        if (controller.favorites.isEmpty) {
          return const Center(child: Text("Sin favoritos"));
        }

        return ListView.builder(
          itemCount: controller.favorites.length,
          itemBuilder: (_, i) {
            final item = controller.favorites[i];

            return ListTile(
              title: Text(item),
              trailing: IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () => controller.toggleFavorite(item),
              ),
            );
          },
        );
      }),
    );
  }
}