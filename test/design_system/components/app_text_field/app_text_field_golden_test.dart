@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/app_text_field/app_text_field.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import '../../../helpers/golden.dart';

void main() {
  testWidgets('app_text_field', (tester) async {
    await expectGolden(
      tester,
      name: 'app_text_field',
      const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppTextField(label: 'Name', hint: 'Your name'),
          SizedBox(height: AppSpacing.xl),
          AppTextField(
            label: 'Address',
            hint: 'Address',
            size: AppFieldSize.compact,
          ),
          SizedBox(height: AppSpacing.xl),
          ColoredBox(
            color: AppColors.surfaceMuted,
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: AppTextField(
                label: 'Card Number',
                hint: 'Card number',
                background: AppFieldBackground.surface,
              ),
            ),
          ),
        ],
      ),
    );
  });
}
