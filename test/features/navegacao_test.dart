import 'package:design_to_code/design_system/app_theme.dart';
import 'package:design_to_code/design_system/components/app_logo/app_logo.dart';
import 'package:design_to_code/features/category/category/category_mock.dart';
import 'package:design_to_code/features/category/category/category_screen.dart';
import 'package:design_to_code/features/dashboard/dashboard/dashboard_mock.dart';
import 'package:design_to_code/features/dashboard/dashboard/dashboard_screen.dart';
import 'package:design_to_code/features/detail/detail/detail_mock.dart';
import 'package:design_to_code/features/detail/detail/detail_screen.dart';
import 'package:design_to_code/features/home/home/home_mock.dart';
import 'package:design_to_code/features/home/home/home_screen.dart';
import 'package:design_to_code/features/payment/payment/payment_mock.dart';
import 'package:design_to_code/features/payment/payment/payment_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Callbacks de navegação de cada tela (o main.dart liga cada um a uma rota).
Future<void> _abrir(WidgetTester tester, Widget tela) async {
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = const Size(1440, 3000);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(MaterialApp(theme: AppTheme.light, home: tela));
}

Future<void> _tocar(WidgetTester tester, Finder f) async {
  await tester.ensureVisible(f);
  await tester.tap(f);
  await tester.pump();
}

void main() {
  testWidgets('Home: logo, card, View All, banner e Show more', (tester) async {
    final eventos = <String>[];
    await _abrir(
      tester,
      HomeScreen(
        data: homeMock,
        onLogo: () => eventos.add('logo'),
        onOpenCar: (id) => eventos.add('car:$id'),
        onOpenCategory: () => eventos.add('category'),
      ),
    );
    await _tocar(tester, find.byType(AppLogo).first);
    await _tocar(tester, find.byKey(const Key('home-view-all')));
    await _tocar(tester, find.text(homeMock.banners.first.actionLabel).first);
    final car = homeMock.popularCars.first;
    await _tocar(
      tester,
      find.descendant(
        of: find.byKey(Key('home-car-${car.id}')),
        matching: find.text(homeMock.rentLabel),
      ),
    );
    await _tocar(tester, find.byKey(const Key('home-show-more')));
    expect(eventos, [
      'logo',
      'category',
      'category',
      'car:${car.id}',
      'category',
    ]);
  });

  testWidgets('Category: logo e card', (tester) async {
    final eventos = <String>[];
    await _abrir(
      tester,
      CategoryScreen(
        data: categoryMock,
        onLogo: () => eventos.add('logo'),
        onOpenCar: (id) => eventos.add('car:$id'),
      ),
    );
    await _tocar(tester, find.byType(AppLogo).first);
    final car = categoryMock.cars.first;
    await _tocar(
      tester,
      find.descendant(
        of: find.byKey(Key('category-car-${car.id}')),
        matching: find.text(categoryMock.rentLabel),
      ),
    );
    expect(eventos, ['logo', 'car:${car.id}']);
  });

  testWidgets('Detail: Rent Now, View All, card e logo', (tester) async {
    final eventos = <String>[];
    await _abrir(
      tester,
      DetailScreen(
        data: detailMock,
        onLogo: () => eventos.add('logo'),
        onOpenCar: (id) => eventos.add('car:$id'),
        onOpenCategory: () => eventos.add('category'),
        onRent: () => eventos.add('rent'),
      ),
    );
    await _tocar(tester, find.byKey(const Key('detail-rent')));
    await _tocar(tester, find.byKey(const Key('detail-view-all-recent')));
    final car = detailMock.recentCars.first;
    await _tocar(
      tester,
      find.descendant(
        of: find.byKey(Key('detail-car-${car.id}')),
        matching: find.text(detailMock.rentLabel),
      ),
    );
    await _tocar(tester, find.byType(AppLogo).first);
    expect(eventos, ['rent', 'category', 'car:${car.id}', 'logo']);
  });

  testWidgets('Payment e Dashboard: logo', (tester) async {
    final eventos = <String>[];
    await _abrir(
      tester,
      PaymentScreen(data: paymentMock, onLogo: () => eventos.add('payment')),
    );
    await _tocar(tester, find.byType(AppLogo).first);
    await _abrir(
      tester,
      DashboardScreen(
        data: dashboardMock,
        onLogo: () => eventos.add('dashboard'),
      ),
    );
    await _tocar(tester, find.byType(AppLogo).first);
    expect(eventos, ['payment', 'dashboard']);
  });
}
