import 'package:design_to_code/design_system/components/price_row/price_row.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

TextStyle _estilo(WidgetTester tester, String texto) =>
    tester.widget<Text>(find.text(texto)).style!;

void main() {
  testWidgets('linha: rótulo body medium secundário, valor body semibold', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(const PriceRow(label: 'Subtotal', value: r'$80.00')),
    );
    expect(_estilo(tester, 'Subtotal').fontSize, AppTextStyles.body.fontSize);
    expect(_estilo(tester, 'Subtotal').fontWeight, AppFontWeights.medium);
    expect(_estilo(tester, 'Subtotal').color, AppColors.textSecondary);
    expect(_estilo(tester, r'$80.00').fontSize, AppTextStyles.body.fontSize);
    expect(_estilo(tester, r'$80.00').fontWeight, AppFontWeights.semibold);
    expect(_estilo(tester, r'$80.00').color, AppColors.textPrimary);
  });

  testWidgets('valor encostado à direita', (tester) async {
    await tester.pumpWidget(
      wrap(const PriceRow(label: 'Tax', value: r'$0')),
    );
    expect(
      tester.getTopRight(find.text(r'$0')).dx,
      tester.getTopRight(find.byType(PriceRow)).dx,
    );
  });

  testWidgets('compact: rótulo caption, valor continua body', (tester) async {
    await tester.pumpWidget(
      wrap(
        const PriceRow(
          label: 'Subtotal',
          value: r'$80.00',
          density: AppDensity.compact,
        ),
      ),
    );
    expect(_estilo(tester, 'Subtotal').fontSize, AppTextStyles.caption.fontSize);
    expect(_estilo(tester, r'$80.00').fontSize, AppTextStyles.body.fontSize);
  });

  testWidgets('total: título h5, legenda bodySmall, valor h3 bold', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        const PriceRow.total(
          label: 'Total Rental Price',
          caption: 'Overall price and includes rental discount',
          value: r'$80.00',
        ),
      ),
    );
    expect(
      _estilo(tester, 'Total Rental Price').fontSize,
      AppTextStyles.h5.fontSize,
    );
    expect(
      _estilo(tester, 'Total Rental Price').color,
      AppColors.textPrimary,
    );
    final legenda = _estilo(tester, 'Overall price and includes rental discount');
    expect(legenda.fontSize, AppTextStyles.bodySmall.fontSize);
    expect(legenda.color, AppColors.textSecondary);
    expect(_estilo(tester, r'$80.00').fontSize, AppTextStyles.h3.fontSize);
    expect(_estilo(tester, r'$80.00').fontWeight, AppFontWeights.bold);
  });

  testWidgets('total compact: título body, legenda caption, valor h5', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        const PriceRow.total(
          label: 'Total Rental Price',
          caption: 'Overall price rental',
          value: r'$80.00',
          density: AppDensity.compact,
        ),
      ),
    );
    expect(
      _estilo(tester, 'Total Rental Price').fontSize,
      AppTextStyles.body.fontSize,
    );
    expect(
      _estilo(tester, 'Overall price rental').fontSize,
      AppTextStyles.caption.fontSize,
    );
    expect(_estilo(tester, r'$80.00').fontSize, AppTextStyles.h5.fontSize);
  });
}
