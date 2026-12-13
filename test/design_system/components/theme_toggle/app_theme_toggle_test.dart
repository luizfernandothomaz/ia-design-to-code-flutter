import 'package:design_to_code/design_system/components/theme_toggle/app_theme_toggle.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('tamanho: 2 botões + padding de token', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Center(child: AppThemeToggle(isDark: false, onChanged: (_) {})),
      ),
    );
    const p = AppSizes.themeTogglePadding;
    const k = AppSizes.themeToggleKnobSize;
    expect(
      tester.getSize(find.byType(AppThemeToggle)),
      const Size(2 * k + 3 * p, k + 2 * p),
    );
  });

  testWidgets('toque inverte o valor; semântica toggled', (tester) async {
    bool? valor;
    await tester.pumpWidget(
      MaterialApp(
        home: Center(
          child: AppThemeToggle(isDark: false, onChanged: (v) => valor = v),
        ),
      ),
    );
    await tester.tap(find.byType(AppThemeToggle));
    expect(valor, isTrue);
    expect(
      tester.getSemantics(find.byType(AppThemeToggle)),
      matchesSemantics(
        label: 'Dark Mode',
        hasToggledState: true,
        hasTapAction: true,
      ),
    );
  });
}
