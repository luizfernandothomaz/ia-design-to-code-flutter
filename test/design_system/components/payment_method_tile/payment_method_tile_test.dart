import 'package:design_to_code/design_system/components/app_radio/app_radio.dart';
import 'package:design_to_code/design_system/components/payment_method_tile/payment_method_tile.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

const _conteudo = Text('Card Number');

Container _caixa(WidgetTester tester) => tester.widget<Container>(
      find
          .descendant(
            of: find.byType(PaymentMethodTile),
            matching: find.byType(Container),
          )
          .first,
    );

void main() {
  testWidgets('fechado no web: altura do campo, fundo muted, raio input', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(PaymentMethodTile(label: 'PayPal', selected: false, onSelected: () {})),
    );
    expect(
      tester.getSize(find.byType(PaymentMethodTile)).height,
      AppSizes.paymentTileHeight,
    );
    final decoration = _caixa(tester).decoration! as BoxDecoration;
    expect(decoration.color, AppColors.surfaceMuted);
    expect(decoration.borderRadius, AppRadius.inputAll);
    expect(
      tester.getTopLeft(find.byType(AppRadio)).dx -
          tester.getTopLeft(find.byType(PaymentMethodTile)).dx,
      AppSizes.paymentTilePadding,
    );
  });

  testWidgets('rótulo body semibold a radioGap do radio', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(PaymentMethodTile(label: 'PayPal', selected: false, onSelected: () {})),
    );
    final estilo = tester.widget<Text>(find.text('PayPal')).style!;
    expect(estilo.fontSize, AppTextStyles.body.fontSize);
    expect(estilo.fontWeight, AppFontWeights.semibold);
    expect(
      tester.getTopLeft(find.text('PayPal')).dx -
          tester.getTopRight(find.byType(AppRadio)).dx,
      AppSizes.paymentTileRadioGap,
    );
  });

  testWidgets('conteúdo só aparece selecionado, gap xxl abaixo do cabeçalho', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        PaymentMethodTile(
          label: 'Credit Card',
          selected: false,
          onSelected: () {},
          child: _conteudo,
        ),
      ),
    );
    expect(find.text('Card Number'), findsNothing);

    await tester.pumpWidget(
      wrap(
        PaymentMethodTile(
          label: 'Credit Card',
          selected: true,
          onSelected: () {},
          child: _conteudo,
        ),
      ),
    );
    expect(find.text('Card Number'), findsOneWidget);
    expect(_caixa(tester).padding, const EdgeInsets.all(AppSizes.paymentTilePadding));
    final radioRow = tester.getRect(find.byType(AppRadio));
    final titulo = tester.getRect(find.text('Credit Card'));
    final cabecalhoBottom = radioRow.bottom > titulo.bottom ? radioRow.bottom : titulo.bottom;
    expect(
      tester.getTopLeft(find.text('Card Number')).dy - cabecalhoBottom,
      AppSizes.paymentTileContentGap,
    );
  });

  testWidgets('compact: padding md em volta e rótulo bodySmall', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        PaymentMethodTile(
          label: 'PayPal',
          selected: false,
          onSelected: () {},
          density: AppDensity.compact,
        ),
      ),
    );
    expect(
      _caixa(tester).padding,
      const EdgeInsets.all(AppSizes.paymentTilePaddingCompact),
    );
    expect(
      tester.widget<Text>(find.text('PayPal')).style!.fontSize,
      AppTextStyles.bodySmall.fontSize,
    );
  });

  testWidgets('toque no cabeçalho seleciona; logo fica à direita', (
    tester,
  ) async {
    var toques = 0;
    await tester.pumpWidget(
      wrap(
        PaymentMethodTile(
          label: 'Bitcoin',
          selected: false,
          onSelected: () => toques++,
          trailing: const SizedBox(key: Key('logo'), width: 40, height: 20),
        ),
      ),
    );
    await tester.tap(find.text('Bitcoin'));
    expect(toques, 1);
    expect(
      tester.getTopRight(find.byType(PaymentMethodTile)).dx -
          tester.getTopRight(find.byKey(const Key('logo'))).dx,
      AppSizes.paymentTilePadding,
    );
  });

  testWidgets('semântica de radio com rótulo', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(
      wrap(PaymentMethodTile(label: 'PayPal', selected: true, onSelected: () {})),
    );
    expect(
      tester.getSemantics(find.text('PayPal')),
      matchesSemantics(
        label: 'PayPal',
        isInMutuallyExclusiveGroup: true,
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
