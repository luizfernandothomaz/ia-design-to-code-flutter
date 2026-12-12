@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/app_promo_code_field/app_promo_code_field.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import '../../../helpers/golden.dart';

void main() {
  testWidgets('app_promo_code_field', (tester) async {
    await expectGolden(
      tester,
      name: 'app_promo_code_field',
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppPromoCodeField(
            hint: 'Apply promo code',
            actionLabel: 'Apply now',
            onApply: (_) {},
          ),
          const SizedBox(height: AppSpacing.xl),
          AppPromoCodeField(
            hint: 'Apply promo code',
            actionLabel: 'Apply now',
            size: AppFieldSize.compact,
            onApply: (_) {},
          ),
        ],
      ),
    );
  });
}
