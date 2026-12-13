import 'package:design_to_code/design_system/components/app_slider/app_slider.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

Finder _thumb() => find.descendant(
  of: find.byType(AppSlider),
  matching: find.byWidgetPredicate(
    (w) =>
        w is Container &&
        (w.decoration as BoxDecoration?)?.shape == BoxShape.circle,
  ),
);

Widget _slider(double value, {ValueChanged<double>? onChanged}) => wrap(
  SizedBox(
    width: 296,
    child: AppSlider(
      value: value,
      min: 0,
      max: 100,
      onChanged: onChanged,
      semanticLabel: 'Price',
      semanticFormatter: (v) => 'Max. \$${v.toStringAsFixed(2)}',
    ),
  ),
);

void main() {
  testWidgets('altura = polegar com anel; polegar 16 + anel 4 branco', (
    tester,
  ) async {
    await tester.pumpWidget(_slider(50));
    expect(
      tester.getSize(find.byType(AppSlider)).height,
      AppSizes.sliderThumbSize + 2 * AppSizes.sliderThumbRing,
    );
    final thumb = tester.widget<Container>(_thumb());
    final box = thumb.decoration! as BoxDecoration;
    expect(box.color, AppColors.primary);
    expect((box.border! as Border).top.width, AppSizes.sliderThumbRing);
    expect((box.border! as Border).top.color, AppColors.surface);
  });

  testWidgets('polegar vai do início ao fim do trilho', (tester) async {
    await tester.pumpWidget(_slider(0));
    final slider = tester.getRect(find.byType(AppSlider));
    expect(tester.getRect(_thumb()).left, slider.left);
    await tester.pumpWidget(_slider(100));
    expect(tester.getRect(_thumb()).right, slider.right);
  });

  testWidgets('tocar no trilho escolhe o valor', (tester) async {
    double? valor;
    await tester.pumpWidget(_slider(10, onChanged: (v) => valor = v));
    final slider = tester.getRect(find.byType(AppSlider));
    await tester.tapAt(slider.center);
    expect(valor, moreOrLessEquals(50, epsilon: 0.5));
    await tester.tapAt(slider.centerRight - const Offset(1, 0));
    expect(valor, 100);
  });

  testWidgets('semântica: slider com valor formatado e passos de 10%', (
    tester,
  ) async {
    double? valor;
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(_slider(50, onChanged: (v) => valor = v));
    expect(
      tester.getSemantics(find.byType(AppSlider)),
      matchesSemantics(
        label: 'Price',
        value: r'Max. $50.00',
        increasedValue: r'Max. $60.00',
        decreasedValue: r'Max. $40.00',
        isSlider: true,
        hasEnabledState: true,
        isEnabled: true,
        hasIncreaseAction: true,
        hasDecreaseAction: true,
      ),
    );
    tester.semantics.increase(find.semantics.byLabel('Price'));
    expect(valor, 60);
    handle.dispose();
  });

  testWidgets('sem onChanged: desabilitado', (tester) async {
    await tester.pumpWidget(_slider(50));
    await tester.tap(find.byType(AppSlider));
    // Nenhuma exceção: o toque é ignorado.
    expect(tester.takeException(), isNull);
  });
}
