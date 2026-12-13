import 'package:flutter/material.dart';

import 'design_system/app_theme.dart';
import 'features/category/category/category_mock.dart';
import 'features/category/category/category_screen.dart';
import 'features/home/home/home_mock.dart';
import 'features/home/home/home_screen.dart';

void main() {
  runApp(const MorentApp());
}

/// App do Car Rent. Nesta fase cada tela abre por rota, com dados mock
/// (no navegador: `/#/` = Home, `/#/category` = Category). Ainda não há
/// navegação entre as telas.
class MorentApp extends StatelessWidget {
  const MorentApp({super.key});

  static const homeRoute = '/';
  static const categoryRoute = '/category';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MORENT',
      theme: AppTheme.light,
      debugShowCheckedModeBanner: false,
      initialRoute: homeRoute,
      routes: {
        homeRoute: (_) => HomeScreen(data: homeMock),
        categoryRoute: (_) => CategoryScreen(data: categoryMock),
      },
    );
  }
}
