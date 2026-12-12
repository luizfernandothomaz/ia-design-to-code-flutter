@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/app_checkbox/app_checkbox.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import '../../../helpers/golden.dart';

void main() {
  testWidgets('app_checkbox', (tester) async {
    const marketing =
        'I agree with sending an Marketing and newsletter emails. No spam, promissed!';
    await expectGolden(
      tester,
      name: 'app_checkbox',
      width: 640,
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              AppCheckbox(value: false, onChanged: (_) {}),
              const SizedBox(width: AppSpacing.md),
              AppCheckbox(value: true, onChanged: (_) {}),
              const SizedBox(width: AppSpacing.md),
              AppCheckbox(
                value: false,
                size: AppFieldSize.compact,
                onChanged: (_) {},
              ),
              const SizedBox(width: AppSpacing.md),
              AppCheckbox(
                value: true,
                size: AppFieldSize.compact,
                onChanged: (_) {},
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          AppCheckboxTile(value: false, label: marketing, onChanged: (_) {}),
          const SizedBox(height: AppSpacing.md),
          AppCheckboxTile(
            value: true,
            label: 'I agree with our terms and conditions and privacy policy.',
            onChanged: (_) {},
          ),
          const SizedBox(height: AppSpacing.xl),
          SizedBox(
            width: 280,
            child: AppCheckboxTile(
              value: false,
              label: marketing,
              size: AppFieldSize.compact,
              onChanged: (_) {},
            ),
          ),
        ],
      ),
    );
  });
}
