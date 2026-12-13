@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/promo_banner/promo_banner.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';
import '../../../helpers/mock_images.dart';

void main() {
  testWidgets('promo_banner', (tester) async {
    await expectGolden(
      tester,
      name: 'promo_banner',
      width: 640 * 2 + AppSpacing.xxl + 2 * AppSpacing.xl,
      background: AppColors.background,
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: PromoBanner(
              title: 'The Best Platform\nfor Car Rental',
              text:
                  'Ease of doing a car rental safely and\nreliably. Of course at a low price.',
              actionLabel: 'Rental Car',
              onAction: () {},
              image: const Image(image: mockBannerCar),
            ),
          ),
          const SizedBox(width: AppSpacing.xxl),
          Expanded(
            child: PromoBanner(
              title: 'Easy way to rent a\ncar at a low price',
              text:
                  'Providing cheap car rental services\nand safe and comfortable facilities.',
              actionLabel: 'Rental Car',
              onAction: () {},
              image: const Image(image: mockBannerCar2),
              tone: PromoBannerTone.primary,
            ),
          ),
        ],
      ),
    );
  });
}
