import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/routes/app_pages.dart';
import 'app/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Favorites GetX Demo',
      debugShowCheckedModeBanner: false,

      /// 👇 AQUI aplicas el estilo
      theme: AppTheme.lightTheme,

      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
    );
  }
}