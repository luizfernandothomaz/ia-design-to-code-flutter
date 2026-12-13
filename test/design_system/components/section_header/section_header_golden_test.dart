@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/section_header/section_header.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

void main() {
  testWidgets('section_header', (tester) async {
    await expectGolden(
      tester,
      name: 'section_header',
      width: 480,
      const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeader(
            title: 'Billing Info',
            subtitle: 'Please enter your billing info',
            step: 'Step 1 of 4',
          ),
          SizedBox(height: AppSpacing.xl),
          SectionHeader(
            title: 'Billing Info',
            subtitle: 'Please enter your billing info',
            step: 'Step 1 of 4',
            density: AppDensity.compact,
          ),
          SizedBox(height: AppSpacing.xl),
          SectionHeader(
            title: 'Rental Summary',
            subtitle:
                'Prices may change depending on the length of the rental and '
                'the price of your rental car.',
          ),
        ],
      ),
    );
  });
}
