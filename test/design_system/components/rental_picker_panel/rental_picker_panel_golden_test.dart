@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/rental_picker_panel/rental_picker_panel.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

const _campos = [
  RentalPickerField(label: 'Locations', hint: 'Select your city'),
  RentalPickerField(label: 'Date', hint: 'Select your date'),
  RentalPickerField(label: 'Time', hint: 'Select your time', value: '07.00'),
];

void main() {
  testWidgets('rental_picker_panel', (tester) async {
    await expectGolden(
      tester,
      name: 'rental_picker_panel',
      width: 582 + 2 * AppSpacing.xl,
      background: AppColors.background,
      const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          RentalPickerPanel(
            label: 'Pick - Up',
            selected: true,
            onSelected: null,
            fields: _campos,
          ),
          SizedBox(height: AppSpacing.xl),
          RentalPickerPanel(
            label: 'Drop - Off',
            selected: true,
            onSelected: null,
            tone: AppRadioTone.info,
            fields: _campos,
          ),
        ],
      ),
    );
  });
}
