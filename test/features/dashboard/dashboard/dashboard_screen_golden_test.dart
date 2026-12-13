@Tags(['golden'])
library;

import 'package:design_to_code/design_system/app_theme.dart';
import 'package:design_to_code/features/dashboard/dashboard/dashboard_mock.dart';
import 'package:design_to_code/features/dashboard/dashboard/dashboard_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Frame do Figma: 1440 de largura (PNG 2x: 2880 × 2048).
const _frame = Size(1440, 1024);

void main() {
  testWidgets('dashboard', (tester) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = _frame;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: DashboardScreen(data: dashboardMock),
      ),
    );
    // Imagens mock e ícones carregam do asset bundle de forma assíncrona.
    await tester.runAsync(() async {
      final context = tester.element(find.byType(DashboardScreen));
      await Future.wait([
        precacheImage(dashboardMock.avatar, context),
        precacheImage(dashboardMock.carPhoto, context),
        precacheImage(dashboardMock.map, context),
        for (final t in dashboardMock.transactions)
          precacheImage(t.photo, context),
      ]);
      await Future<void>.delayed(const Duration(milliseconds: 300));
    });
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(DashboardScreen),
      matchesGoldenFile('goldens/dashboard.png'),
    );
  });
}
