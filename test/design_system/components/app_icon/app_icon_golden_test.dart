@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/app_icon/app_icon.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Grade com todos os ícones do catálogo, nos 3 tamanhos de token e em 2 cores.
/// Sem texto, para não depender de fonte.
void main() {
  const sizes = [AppSizes.iconSm, AppSizes.iconMd, AppSizes.iconLg];
  const colors = [AppColors.textPrimary, AppColors.primary];
  const cell = AppSizes.iconLg + AppSpacing.xs;

  testWidgets('catálogo de ícones', (tester) async {
    const columns = 6; // 3 tamanhos x 2 cores
    final width = cell * columns + AppSpacing.md * 2;
    final height = cell * AppIcons.values.length + AppSpacing.md * 2;
    tester.view
      ..devicePixelRatio = 2
      ..physicalSize = Size(width * 2, height * 2);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: RepaintBoundary(
          key: const Key('grade'),
          child: ColoredBox(
            color: AppColors.surface,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                children: [
                  for (final icon in AppIcons.values)
                    Row(
                      children: [
                        for (final color in colors)
                          for (final size in sizes)
                            SizedBox.square(
                              dimension: cell,
                              child: Center(
                                child: AppIcon(icon, size: size, color: color),
                              ),
                            ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    // Os ícones carregam do asset bundle de forma assíncrona.
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 500)));
    await tester.pumpAndSettle();

    await expectLater(
      find.byKey(const Key('grade')),
      matchesGoldenFile('goldens/app_icon_catalogo.png'),
    );
  });
}
