@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/rental_picker_bar/rental_picker_bar.dart';
import 'package:design_to_code/design_system/components/rental_picker_panel/rental_picker_panel.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

const _campos = [
  RentalPickerField(label: 'Locations', hint: 'Select your city'),
  RentalPickerField(label: 'Date', hint: 'Select your date'),
  RentalPickerField(label: 'Time', hint: 'Select your time'),
];

RentalPickerPanel _painel(
  String label,
  AppRadioTone tone,
  RentalPickerPanelSize size,
) => RentalPickerPanel(
  label: label,
  selected: true,
  onSelected: null,
  tone: tone,
  size: size,
  fields: _campos,
);

void main() {
  testWidgets('rental_picker_bar', (tester) async {
    await expectGolden(
      tester,
      name: 'rental_picker_bar',
      width: 1016 + 2 * AppSpacing.xl,
      background: AppColors.background,
      Column(
        children: [
          for (final (layout, size) in [
            (RentalPickerBarLayout.spaced, RentalPickerPanelSize.regular),
            (RentalPickerBarLayout.overlap, RentalPickerPanelSize.narrow),
          ]) ...[
            RentalPickerBar(
              layout: layout,
              pickUp: _painel('Pick - Up', AppRadioTone.primary, size),
              dropOff: _painel('Drop - Off', AppRadioTone.info, size),
              onSwap: () {},
            ),
            const SizedBox(height: AppSpacing.xl),
          ],
        ],
      ),
    );
  });
}
