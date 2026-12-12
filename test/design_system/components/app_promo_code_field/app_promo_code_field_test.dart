import 'package:design_to_code/design_system/components/app_promo_code_field/app_promo_code_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

void main() {
  testWidgets('Apply now envia o código digitado', (tester) async {
    String? aplicado;
    await tester.pumpWidget(
      wrap(
        AppPromoCodeField(
          hint: 'Apply promo code',
          actionLabel: 'Apply now',
          onApply: (c) => aplicado = c,
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), 'MORENT10');
    await tester.tap(find.text('Apply now'));
    expect(aplicado, 'MORENT10');
  });

  testWidgets('Enter no teclado também aplica', (tester) async {
    String? aplicado;
    await tester.pumpWidget(
      wrap(
        AppPromoCodeField(
          hint: 'Apply promo code',
          actionLabel: 'Apply now',
          onApply: (c) => aplicado = c,
        ),
      ),
    );
    await tester.enterText(find.byType(TextField), 'X1');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    expect(aplicado, 'X1');
  });

  testWidgets('ação no estilo do rótulo, sem rótulo acima', (tester) async {
    await tester.pumpWidget(
      wrap(
        AppPromoCodeField(
          hint: 'Apply promo code',
          actionLabel: 'Apply now',
          onApply: (_) {},
        ),
      ),
    );
    final acao = tester.widget<Text>(find.text('Apply now'));
    expect(acao.style, AppFieldSize.regular.labelStyle);
    expect(find.byType(Column), findsNothing);
  });
}
