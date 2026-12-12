import 'package:design_to_code/design_system/components/app_radio/app_radio.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

List<BoxDecoration> _circles(WidgetTester tester) => tester
    .widgetList<Container>(
      find.descendant(
        of: find.byType(AppRadio),
        matching: find.byType(Container),
      ),
    )
    .map((c) => c.decoration! as BoxDecoration)
    .toList();

void main() {
  testWidgets('selecionado: anel tom 100 + ponto da cor', (tester) async {
    await tester.pumpWidget(
      wrap(
        const AppRadio(selected: true, onSelected: null, label: 'Pick - Up'),
      ),
    );

    expect(
      tester.getSize(find.byType(AppRadio)).height,
      greaterThanOrEqualTo(AppSizes.radioSize),
    );
    final c = _circles(tester);
    expect(c[0].color, AppColors.primarySoft);
    expect(c[1].color, AppColors.primary);
    final dot = find
        .descendant(of: find.byType(AppRadio), matching: find.byType(Container))
        .last;
    expect(tester.getSize(dot), const Size.square(AppSizes.radioDotSize));
  });

  testWidgets('tom info (Drop-Off)', (tester) async {
    await tester.pumpWidget(
      wrap(
        const AppRadio(
          selected: true,
          onSelected: null,
          label: 'Drop - Off',
          tone: AppRadioTone.info,
        ),
      ),
    );
    final c = _circles(tester);
    expect(c[0].color, AppColors.infoSoft);
    expect(c[1].color, AppColors.info);
  });

  testWidgets('não selecionado: mesmo tamanho, borda border, fundo surface', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(AppRadio(selected: false, onSelected: () {})));
    final c = _circles(tester);
    expect(c, hasLength(1));
    expect(c[0].color, AppColors.surface);
    expect((c[0].border! as Border).top.color, AppColors.border);
    expect(
      tester.getSize(find.byType(AppRadio)),
      const Size.square(AppSizes.radioSize),
    );
  });

  testWidgets('toque seleciona e semântica de grupo', (tester) async {
    final handle = tester.ensureSemantics();
    var taps = 0;
    await tester.pumpWidget(
      wrap(
        AppRadio(selected: false, label: 'PayPal', onSelected: () => taps++),
      ),
    );
    await tester.tap(find.byType(AppRadio));
    expect(taps, 1);
    expect(
      tester.getSemantics(find.byType(AppRadio)),
      matchesSemantics(
        label: 'PayPal',
        hasCheckedState: true,
        isChecked: false,
        isInMutuallyExclusiveGroup: true,
        hasEnabledState: true,
        isEnabled: true,
        hasTapAction: true,
      ),
    );
    handle.dispose();
  });
}
