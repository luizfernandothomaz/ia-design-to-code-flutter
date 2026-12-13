@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/app_divider/app_divider.dart';
import 'package:design_to_code/design_system/components/price_row/price_row.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

void main() {
  testWidgets('price_row', (tester) async {
    await expectGolden(
      tester,
      name: 'price_row',
      width: 492,
      const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppDivider(),
          SizedBox(height: AppSpacing.xl),
          PriceRow(label: 'Subtotal', value: r'$80.00'),
          SizedBox(height: AppSpacing.xl),
          PriceRow(label: 'Tax', value: r'$0'),
          SizedBox(height: AppSpacing.xl),
          PriceRow.total(
            label: 'Total Rental Price',
            caption: 'Overall price and includes rental discount',
            value: r'$80.00',
          ),
          SizedBox(height: AppSpacing.xxl),
          PriceRow(
            label: 'Subtotal',
            value: r'$80.00',
            density: AppDensity.compact,
          ),
          SizedBox(height: AppSpacing.md),
          PriceRow.total(
            label: 'Total Rental Price',
            caption: 'Overall price rental',
            value: r'$80.00',
            density: AppDensity.compact,
          ),
        ],
      ),
    );
  });
}
