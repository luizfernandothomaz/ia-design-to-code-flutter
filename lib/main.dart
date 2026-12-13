import 'package:flutter/material.dart';

import 'design_system/app_theme.dart';
import 'features/category/category/category_mock.dart';
import 'features/category/category/category_screen.dart';
import 'features/dashboard/dashboard/dashboard_mock.dart';
import 'features/dashboard/dashboard/dashboard_screen.dart';
import 'features/detail/detail/detail_mock.dart';
import 'features/detail/detail/detail_screen.dart';
import 'features/home/home/home_mock.dart';
import 'features/home/home/home_screen.dart';
import 'features/payment/payment/payment_mock.dart';
import 'features/payment/payment/payment_screen.dart';

void main() {
  runApp(const MorentApp());
}

/// App do Car Rent. Nesta fase cada tela abre por rota, com dados mock
/// (no navegador: `/#/` = Home, `/#/category` = Category, `/#/detail` =
/// Detail, `/#/payment` = Payment, `/#/dashboard` = Dashboard Admin). Ainda não há
/// navegação entre as telas.
class MorentApp extends StatelessWidget {
  const MorentApp({super.key});

  static const homeRoute = '/';
  static const categoryRoute = '/category';
  static const detailRoute = '/detail';
  static const paymentRoute = '/payment';
  static const dashboardRoute = '/dashboard';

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
        detailRoute: (_) => DetailScreen(data: detailMock),
        paymentRoute: (_) => PaymentScreen(data: paymentMock),
        dashboardRoute: (_) => DashboardScreen(data: dashboardMock),
      },
    );
  }
}
