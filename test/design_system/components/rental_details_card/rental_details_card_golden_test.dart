@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/app_radio/app_radio.dart';
import 'package:design_to_code/design_system/components/inline_select/inline_select.dart';
import 'package:design_to_code/design_system/components/price_row/price_row.dart';
import 'package:design_to_code/design_system/components/rental_details_card/rental_details_card.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';
import '../../../helpers/mock_images.dart';

void main() {
  testWidgets('rental_details_card', (tester) async {
    await tester.runAsync(
      () => Future.wait([
        precacheImage(mockDashboardMap, tester.binding.rootElement!),
        precacheImage(mockDashboardCar, tester.binding.rootElement!),
      ]),
    );
    await expectGolden(
      tester,
      name: 'rental_details_card',
      width: 582,
      background: AppColors.background,
      RentalDetailsCard(
        title: 'Details Rental',
        map: mockDashboardMap,
        photo: mockDashboardCar,
        carName: 'Nissan GT - R',
        carType: 'Sport Car',
        code: '#9761',
        groups: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppRadio(selected: true, onSelected: () {}, label: 'Pick - Up'),
              const SizedBox(height: AppSizes.rentalDetailsRadioGap),
              const InlineSelectRow(
                children: [
                  InlineSelect(
                    label: 'Locations',
                    value: 'Kota Semarang',
                    onTap: null,
                  ),
                  InlineSelect(
                    label: 'Date',
                    value: '20 July 2022',
                    onTap: null,
                  ),
                  InlineSelect(label: 'Time', value: '07.00', onTap: null),
                ],
              ),
            ],
          ),
        ],
        total: const PriceRow.total(
          label: 'Total Rental Price',
          caption: 'Overall price and includes rental discount',
          value: r'$80.00',
        ),
      ),
    );
  });
}
