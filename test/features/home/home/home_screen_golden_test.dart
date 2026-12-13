@Tags(['golden'])
library;

import 'package:design_to_code/design_system/app_theme.dart';
import 'package:design_to_code/features/home/home/home_mock.dart';
import 'package:design_to_code/features/home/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Frame do Figma: 1440 de largura (PNG 2x: 2880 × 5448).
const _frame = Size(1440, 2724);

void main() {
  testWidgets('home', (tester) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = _frame;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: HomeScreen(data: homeMock),
      ),
    );
    // Imagens mock e ícones carregam do asset bundle de forma assíncrona.
    await tester.runAsync(() async {
      final context = tester.element(find.byType(HomeScreen));
      await Future.wait([
        precacheImage(homeMock.avatar, context),
        for (final b in homeMock.banners) precacheImage(b.image, context),
        for (final c in [...homeMock.popularCars, ...homeMock.recommendedCars])
          precacheImage(c.image, context),
      ]);
      await Future<void>.delayed(const Duration(milliseconds: 300));
    });
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(HomeScreen),
      matchesGoldenFile('goldens/home.png'),
    );
  });
}
