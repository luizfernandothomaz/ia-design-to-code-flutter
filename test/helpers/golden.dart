import 'package:design_to_code/design_system/app_theme.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Monta [child] numa prancha de [width] pt (2x), espera os ícones carregarem
/// e compara com `goldens/<name>.png`.
Future<void> expectGolden(
  WidgetTester tester,
  Widget child, {
  required String name,
  double width = 480,
  Color background = AppColors.surface,
}) async {
  const key = Key('golden');
  tester.view
    ..devicePixelRatio = 2
    ..physicalSize = Size(width * 2, 4000);
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: Align(
        alignment: Alignment.topLeft,
        child: RepaintBoundary(
          key: key,
          // Material: estilo de texto padrão das telas (dentro de Scaffold).
          child: Material(
            color: background,
            child: Container(
              width: width,
              padding: const EdgeInsets.all(AppSpacing.xl),
              // Column min: a prancha fica com a altura do conteúdo.
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [child],
              ),
            ),
          ),
        ),
      ),
    ),
  );
  // Os ícones carregam do asset bundle de forma assíncrona.
  await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 300)));
  await tester.pumpAndSettle();

  await expectLater(find.byKey(key), matchesGoldenFile('goldens/$name.png'));
}

/// Envolve um widget para widget tests (precisa de Material por causa do TextField).
Widget wrap(Widget child) => MaterialApp(
      theme: AppTheme.light,
      home: Scaffold(
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: child,
          ),
        ),
      ),
    );
