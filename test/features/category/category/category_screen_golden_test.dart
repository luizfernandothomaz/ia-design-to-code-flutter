@Tags(['golden'])
library;

import 'package:design_to_code/design_system/app_theme.dart';
import 'package:design_to_code/features/category/category/category_mock.dart';
import 'package:design_to_code/features/category/category/category_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Frame do Figma: 1440 de largura (PNG 2x: 2880 × 4408).
const _frame = Size(1440, 2204);

void main() {
  testWidgets('category', (tester) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = _frame;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: CategoryScreen(data: categoryMock),
      ),
    );
    // Imagens mock e ícones carregam do asset bundle de forma assíncrona.
    await tester.runAsync(() async {
      final context = tester.element(find.byType(CategoryScreen));
      await Future.wait([
        precacheImage(categoryMock.avatar, context),
        for (final c in categoryMock.cars) precacheImage(c.image, context),
      ]);
      await Future<void>.delayed(const Duration(milliseconds: 300));
    });
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(CategoryScreen),
      matchesGoldenFile('goldens/category.png'),
    );
  });
}
