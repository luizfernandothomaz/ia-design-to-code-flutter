@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/app_select_field/app_select_field.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import '../../../helpers/golden.dart';

void main() {
  testWidgets('app_select_field', (tester) async {
    await expectGolden(
      tester,
      name: 'app_select_field',
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppSelectField(
            label: 'Locations',
            hint: 'Select your city',
            onTap: () {},
          ),
          const SizedBox(height: AppSpacing.xl),
          AppSelectField(
            label: 'Date',
            hint: 'Select your date',
            value: '20 July 2022',
            onTap: () {},
          ),
          const SizedBox(height: AppSpacing.xl),
          AppSelectField(
            label: 'Time',
            hint: 'Select your time',
            size: AppFieldSize.compact,
            onTap: () {},
          ),
        ],
      ),
    );
  });
}
