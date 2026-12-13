import 'package:design_to_code/design_system/components/price_tag/price_tag.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

TextStyle _estilo(WidgetTester tester, String texto) =>
    tester.widget<Text>(find.text(texto)).style!;

void main() {
  testWidgets('regular: preço h5 bold, período bodySmall bold', (tester) async {
    await tester.pumpWidget(
      wrap(const PriceTag(price: r'$80.00', period: 'day')),
    );
    expect(_estilo(tester, r'$80.00/').fontSize, AppTextStyles.h5.fontSize);
    expect(_estilo(tester, r'$80.00/').fontWeight, AppFontWeights.bold);
    expect(_estilo(tester, r'$80.00/').color, AppColors.textPrimary);
    expect(_estilo(tester, 'day').fontSize, AppTextStyles.bodySmall.fontSize);
    expect(_estilo(tester, 'day').color, AppColors.textSecondary);
    expect(find.byType(Text), findsNWidgets(2));
  });

  testWidgets('compact: preço body, período caption', (tester) async {
    await tester.pumpWidget(
      wrap(
        const PriceTag(
          price: r'$80.00',
          period: 'day',
          density: AppDensity.compact,
        ),
      ),
    );
    expect(_estilo(tester, r'$80.00/').fontSize, AppTextStyles.body.fontSize);
    expect(_estilo(tester, 'day').fontSize, AppTextStyles.caption.fontSize);
  });

  testWidgets('preço antigo riscado abaixo do preço', (tester) async {
    await tester.pumpWidget(
      wrap(
        const PriceTag(price: r'$80.00', period: 'day', oldPrice: r'$100.00'),
      ),
    );
    final antigo = _estilo(tester, r'$100.00');
    expect(antigo.decoration, TextDecoration.lineThrough);
    expect(antigo.color, AppColors.textSecondary);
    expect(
      tester.getTopLeft(find.text(r'$100.00')).dy,
      greaterThanOrEqualTo(tester.getBottomLeft(find.text(r'$80.00/')).dy),
    );
  });

  testWidgets('período fica pricePeriodGap depois do preço', (tester) async {
    await tester.pumpWidget(
      wrap(const PriceTag(price: r'$80.00', period: 'day')),
    );
    expect(
      tester.getTopLeft(find.text('day')).dx -
          tester.getTopRight(find.text(r'$80.00/')).dx,
      AppSizes.pricePeriodGap,
    );
  });

  testWidgets('large: preço h4 bold, período e antigo em body bold', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        const PriceTag(
          price: r'\$80.00',
          period: 'days',
          oldPrice: r'\$100.00',
          large: true,
        ),
      ),
    );
    final preco = tester.widget<Text>(find.text(r'\$80.00/')).style!;
    expect(preco.fontSize, AppTextStyles.h4.fontSize);
    expect(preco.fontWeight, AppFontWeights.bold);
    expect(
      tester.widget<Text>(find.text('days')).style!.fontSize,
      AppTextStyles.body.fontSize,
    );
    expect(
      tester.widget<Text>(find.text(r'\$100.00')).style!.fontSize,
      AppTextStyles.body.fontSize,
    );
  });
}
