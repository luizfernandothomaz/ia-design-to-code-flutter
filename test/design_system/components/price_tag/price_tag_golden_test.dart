@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/price_tag/price_tag.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

void main() {
  testWidgets('price_tag', (tester) async {
    await expectGolden(
      tester,
      name: 'price_tag',
      width: 360,
      const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PriceTag(price: r'$99.00', period: 'day'),
              SizedBox(height: AppSpacing.md),
              PriceTag(price: r'$80.00', period: 'day', oldPrice: r'$100.00'),
            ],
          ),
          SizedBox(width: AppSpacing.xxl),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PriceTag(
                price: r'$99.00',
                period: 'day',
                density: AppDensity.compact,
              ),
              SizedBox(height: AppSpacing.md),
              PriceTag(
                price: r'$80.00',
                period: 'day',
                oldPrice: r'$100.00',
                density: AppDensity.compact,
              ),
            ],
          ),
        ],
      ),
    );
  });
}
