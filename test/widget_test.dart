import 'package:design_to_code/design_system/app_theme.dart';
import 'package:design_to_code/design_system/components/app_logo/app_logo.dart';
import 'package:design_to_code/features/category/category/category_screen.dart';
import 'package:design_to_code/features/dashboard/dashboard/dashboard_screen.dart';
import 'package:design_to_code/features/detail/detail/detail_screen.dart';
import 'package:design_to_code/features/payment/payment/payment_screen.dart';
import 'package:design_to_code/features/home/home/home_screen.dart';
import 'package:design_to_code/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void _janela(WidgetTester tester) {
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = const Size(1440, 900);
  addTearDown(tester.view.reset);
}

void main() {
  testWidgets('o app abre na Home com o tema do design system', (tester) async {
    _janela(tester);
    await tester.pumpWidget(const MorentApp());

    expect(find.byType(HomeScreen), findsOneWidget);
    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.title, 'MORENT');
    expect(app.theme, AppTheme.light);
    expect(app.debugShowCheckedModeBanner, isFalse);
  });

  testWidgets('rota /category abre a Category', (tester) async {
    _janela(tester);
    await tester.pumpWidget(const MorentApp());
    tester
        .state<NavigatorState>(find.byType(Navigator))
        .pushReplacementNamed(MorentApp.categoryRoute);
    await tester.pumpAndSettle();
    expect(find.byType(CategoryScreen), findsOneWidget);
    expect(find.byType(HomeScreen), findsNothing);
  });

  testWidgets('rota /detail abre a Detail', (tester) async {
    _janela(tester);
    await tester.pumpWidget(const MorentApp());
    tester
        .state<NavigatorState>(find.byType(Navigator))
        .pushReplacementNamed(MorentApp.detailRoute);
    await tester.pumpAndSettle();
    expect(find.byType(DetailScreen), findsOneWidget);
  });

  testWidgets('rota /payment abre a Payment', (tester) async {
    _janela(tester);
    await tester.pumpWidget(const MorentApp());
    tester
        .state<NavigatorState>(find.byType(Navigator))
        .pushReplacementNamed(MorentApp.paymentRoute);
    await tester.pumpAndSettle();
    expect(find.byType(PaymentScreen), findsOneWidget);
  });

  testWidgets('rota /dashboard abre a Dashboard', (tester) async {
    _janela(tester);
    await tester.pumpWidget(const MorentApp());
    tester
        .state<NavigatorState>(find.byType(Navigator))
        .pushReplacementNamed(MorentApp.dashboardRoute);
    await tester.pumpAndSettle();
    expect(find.byType(DashboardScreen), findsOneWidget);
  });

  testWidgets('fluxo: Home → Detail → Payment → logo volta à Home', (
    tester,
  ) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(1440, 3000);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MorentApp());

    final rent = find.text('Rent Now').first;
    await tester.ensureVisible(rent);
    await tester.tap(rent);
    await tester.pumpAndSettle();
    expect(find.byType(DetailScreen), findsOneWidget);

    await tester.tap(find.byKey(const Key('detail-rent')));
    await tester.pumpAndSettle();
    expect(find.byType(PaymentScreen), findsOneWidget);

    await tester.tap(find.byType(AppLogo).first);
    await tester.pumpAndSettle();
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.byType(PaymentScreen), findsNothing);
    expect(
      Navigator.of(tester.element(find.byType(HomeScreen))).canPop(),
      isFalse,
    );
  });

  testWidgets('fluxo: Home View All → Category', (tester) async {
    _janela(tester);
    await tester.pumpWidget(const MorentApp());
    await tester.tap(find.byKey(const Key('home-view-all')));
    await tester.pumpAndSettle();
    expect(find.byType(CategoryScreen), findsOneWidget);
  });
}
