import 'package:design_to_code/design_system/components/app_checkbox/app_checkbox.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

BoxDecoration _caixa(WidgetTester tester) =>
    tester
            .widget<Container>(
              find.descendant(
                of: find.byType(AppCheckboxBox),
                matching: find.byType(Container),
              ),
            )
            .decoration!
        as BoxDecoration;

void main() {
  testWidgets('desmarcado: borda border; marcado: fundo primary', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(AppCheckbox(value: false, onChanged: (_) {})));
    expect(_caixa(tester).color, isNull);
    expect((_caixa(tester).border! as Border).top.color, AppColors.border);
    expect(
      tester.getSize(find.byType(AppCheckboxBox)),
      const Size.square(AppSizes.checkboxSize),
    );

    await tester.pumpWidget(wrap(AppCheckbox(value: true, onChanged: (_) {})));
    expect(_caixa(tester).color, AppColors.primary);
    expect(_caixa(tester).borderRadius, AppRadius.buttonAll);
  });

  testWidgets('compact usa caixa iconSm', (tester) async {
    await tester.pumpWidget(
      wrap(
        AppCheckbox(
          value: false,
          size: AppFieldSize.compact,
          onChanged: (_) {},
        ),
      ),
    );
    expect(
      tester.getSize(find.byType(AppCheckboxBox)),
      const Size.square(AppSizes.checkboxSizeCompact),
    );
  });

  testWidgets('tile: toque em qualquer ponto alterna o valor', (tester) async {
    bool? novo;
    await tester.pumpWidget(
      wrap(
        AppCheckboxTile(
          value: false,
          label: 'I agree with our terms and conditions and privacy policy.',
          onChanged: (v) => novo = v,
        ),
      ),
    );
    await tester.tap(find.textContaining('terms'));
    expect(novo, isTrue);
  });

  testWidgets('tile: fundo muted, raio input, altura mínima 56, semântica', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(
      wrap(AppCheckboxTile(value: true, label: 'Aceito', onChanged: (_) {})),
    );
    final tile = tester.widget<Container>(
      find
          .descendant(
            of: find.byType(AppCheckboxTile),
            matching: find.byType(Container),
          )
          .first,
    );
    final deco = tile.decoration! as BoxDecoration;
    expect(deco.color, AppColors.surfaceMuted);
    expect(deco.borderRadius, AppRadius.inputAll);
    expect(
      tester.getSize(find.byType(AppCheckboxTile)).height,
      greaterThanOrEqualTo(AppSizes.inputHeight),
    );
    expect(
      tester.getSemantics(find.byType(AppCheckboxTile)),
      matchesSemantics(
        label: 'Aceito',
        hasCheckedState: true,
        isChecked: true,
        hasEnabledState: true,
        isEnabled: true,
        hasTapAction: true,
      ),
    );
    handle.dispose();
  });
}
