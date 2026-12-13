@Tags(['golden'])
library;

import 'package:design_to_code/design_system/app_theme.dart';
import 'package:design_to_code/features/detail/detail/detail_mock.dart';
import 'package:design_to_code/features/detail/detail/detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Frame do Figma: 1440 de largura (PNG 2x: 2880 × 5240).
const _frame = Size(1440, 2620);

void main() {
  testWidgets('detail', (tester) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = _frame;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: DetailScreen(data: detailMock),
      ),
    );
    // Imagens mock e ícones carregam do asset bundle de forma assíncrona.
    await tester.runAsync(() async {
      final context = tester.element(find.byType(DetailScreen));
      await Future.wait([
        precacheImage(detailMock.avatar, context),
        precacheImage(detailMock.bannerImage, context),
        for (final p in detailMock.photos) precacheImage(p, context),
        for (final r in detailMock.reviews) precacheImage(r.avatar, context),
        for (final c in [
          ...detailMock.recentCars,
          ...detailMock.recommendedCars,
        ])
          precacheImage(c.image, context),
      ]);
      await Future<void>.delayed(const Duration(milliseconds: 300));
    });
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(DetailScreen),
      matchesGoldenFile('goldens/detail.png'),
    );
  });
}
