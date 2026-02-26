import 'package:get/get.dart';

import '../modules/favorites/favorites_binding.dart';
import '../modules/favorites/products_view.dart';
import '../modules/favorites/favorites_view.dart';
import 'app_routes.dart';

abstract class AppPages {
  static const INITIAL = Routes.PRODUCTS;

  static final routes = [
    GetPage(
      name: Routes.PRODUCTS,
      page: () => ProductsView(),
      binding: FavoritesBinding(),
    ),
    GetPage(
      name: Routes.FAVORITES,
      page: () => const FavoritesView(),
      binding: FavoritesBinding(),
    ),
  ];
}