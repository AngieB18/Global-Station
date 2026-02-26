import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'favorites_controller.dart';
import '../../routes/app_routes.dart';

class ProductsView extends GetView<FavoritesController> {
  ProductsView({super.key});

  final products = ["Laptop", "Mouse", "Teclado", "Monitor", "Tablet"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Productos"),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => Get.toNamed(Routes.FAVORITES),
          )
        ],
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: products.length,
        itemBuilder: (_, i) {
          final item = products[i];

          return Obx(() => Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  title: Text(
                    item,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  leading: const Icon(Icons.devices),
                  trailing: IconButton(
                    icon: Icon(
                      controller.isFavorite(item)
                          ? Icons.favorite
                          : Icons.favorite_border,
                    ),
                    onPressed: () => controller.toggleFavorite(item),
                  ),
                ),
              ));
        },
      ),
    );
  }
}
