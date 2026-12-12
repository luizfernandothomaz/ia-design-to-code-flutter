@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/app_radio/app_radio.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import '../../../helpers/golden.dart';

void main() {
  testWidgets('app_radio', (tester) async {
    await expectGolden(
      tester,
      name: 'app_radio',
      width: 240,
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppRadio(selected: true, onSelected: null, label: 'Pick - Up'),
          const SizedBox(height: AppSpacing.md),
          const AppRadio(
            selected: true,
            onSelected: null,
            label: 'Drop - Off',
            tone: AppRadioTone.info,
          ),
          const SizedBox(height: AppSpacing.md),
          AppRadio(selected: false, onSelected: () {}, label: 'PayPal'),
          const SizedBox(height: AppSpacing.md),
          const Row(
            children: [
              AppRadio(selected: true, onSelected: null),
              SizedBox(width: AppSpacing.md),
              AppRadio(selected: false, onSelected: null),
            ],
          ),
        ],
      ),
    );
  });
}
