@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/app_promo_code_field/app_promo_code_field.dart';
import 'package:design_to_code/design_system/components/price_row/price_row.dart';
import 'package:design_to_code/design_system/components/rental_summary_card/rental_summary_card.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';
import '../../../helpers/mock_images.dart';

void main() {
  testWidgets('rental_summary_card', (tester) async {
    await tester.runAsync(
      () => precacheImage(mockPaymentCar, tester.binding.rootElement!),
    );
    await expectGolden(
      tester,
      name: 'rental_summary_card',
      width: 540,
      background: AppColors.background,
      RentalSummaryCard(
        title: 'Rental Summary',
        subtitle:
            'Prices may change depending on the length of the rental and the price of your rental car.',
        photo: mockPaymentCar,
        carName: 'Nissan GT - R',
        rating: 4,
        reviewsLabel: '440+ Reviewer',
        rows: const [
          PriceRow(label: 'Subtotal', value: r'$80.00'),
          PriceRow(label: 'Tax', value: r'$0'),
        ],
        promoCode: AppPromoCodeField(
          hint: 'Apply promo code',
          actionLabel: 'Apply now',
          onApply: (_) {},
        ),
        total: const PriceRow.total(
          label: 'Total Rental Price',
          caption: 'Overall price and includes rental discount',
          value: r'$80.00',
        ),
      ),
    );
  });
}
