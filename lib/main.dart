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
/// Detail, `/#/payment` = Payment, `/#/dashboard` = Dashboard Admin).
/// Navegação: logo → Home; "Rent Now" dos cards → Detail; "View All", "Show
/// more car" e banners → Category; "Rent Now" da Detail → Payment.
class MorentApp extends StatelessWidget {
  const MorentApp({
    super.key,
    this.initialRoute = homeRoute,
    this.navigatorObservers = const [],
  });

  /// Rota inicial (testes abrem cada tela direto).
  final String initialRoute;

  /// Observadores da navegação (o teste de funcionalidade usa para saber se
  /// um toque navegou).
  final List<NavigatorObserver> navigatorObservers;

  static const homeRoute = '/';
  static const categoryRoute = '/category';
  static const detailRoute = '/detail';
  static const paymentRoute = '/payment';
  static const dashboardRoute = '/dashboard';

  /// Abre [route]. Home volta ao início da pilha; as demais empilham.
  /// Dados mock: a Detail mostra sempre o mesmo carro nesta fase.
  static void _go(BuildContext context, String route) {
    final navigator = Navigator.of(context);
    if (route == homeRoute) {
      navigator.pushNamedAndRemoveUntil(homeRoute, (_) => false);
    } else {
      navigator.pushNamed(route);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MORENT',
      theme: AppTheme.light,
      debugShowCheckedModeBanner: false,
      initialRoute: initialRoute,
      navigatorObservers: navigatorObservers,
      routes: {
        homeRoute: (context) => HomeScreen(
          data: homeMock,
          onLogo: () => _go(context, homeRoute),
          onOpenCar: (_) => _go(context, detailRoute),
          onOpenCategory: () => _go(context, categoryRoute),
        ),
        categoryRoute: (context) => CategoryScreen(
          data: categoryMock,
          onLogo: () => _go(context, homeRoute),
          onOpenCar: (_) => _go(context, detailRoute),
        ),
        detailRoute: (context) => DetailScreen(
          data: detailMock,
          onLogo: () => _go(context, homeRoute),
          onOpenCar: (_) => _go(context, detailRoute),
          onOpenCategory: () => _go(context, categoryRoute),
          onRent: () => _go(context, paymentRoute),
        ),
        paymentRoute: (context) => PaymentScreen(
          data: paymentMock,
          onLogo: () => _go(context, homeRoute),
        ),
        dashboardRoute: (context) => DashboardScreen(
          data: dashboardMock,
          onLogo: () => _go(context, homeRoute),
        ),
      },
    );
  }
}
