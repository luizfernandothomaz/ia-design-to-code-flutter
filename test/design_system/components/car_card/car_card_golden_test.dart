@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/car_card/car_card.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/car_image.dart';
import '../../../helpers/golden.dart';

// O volante ("Manual") ainda não existe na biblioteca: setting-2 no lugar.
const _specs = [
  CarSpec(AppIcons.gasStationBold, '80L'),
  CarSpec(AppIcons.setting2Bold, 'Manual'),
  CarSpec(AppIcons.profile2UserBold, '2 People'),
];

void main() {
  testWidgets('car_card', (tester) async {
    await expectGolden(
      tester,
      name: 'car_card',
      width: 304 * 2 + AppSpacing.xxl + 2 * AppSpacing.xl,
      background: AppColors.background,
      Row(
        children: [
          SizedBox(
            width: 304,
            child: CarCard(
              name: 'Nissan GT - R',
              type: 'Sport',
              image: carImage(),
              specs: _specs,
              price: r'$80.00',
              period: 'day',
              oldPrice: r'$100.00',
              isFavorite: false,
              onFavoriteChanged: (_) {},
              actionLabel: 'Rent Now',
              onAction: () {},
            ),
          ),
          const SizedBox(width: AppSpacing.xxl),
          SizedBox(
            width: 304,
            child: CarCard(
              name: 'Nissan GT - R',
              type: 'Sport',
              image: carImage(),
              specs: _specs,
              price: r'$96.00',
              period: 'day',
              isFavorite: true,
              onFavoriteChanged: (_) {},
              actionLabel: 'Rent Now',
              onAction: () {},
            ),
          ),
        ],
      ),
    );
  });

  testWidgets('car_card_compact', (tester) async {
    await expectGolden(
      tester,
      name: 'car_card_compact',
      width: 327 + 2 * AppSpacing.xl,
      background: AppColors.background,
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 240,
            child: CarCard(
              name: 'Koenigsegg',
              type: 'Sport',
              image: carImage(height: 56),
              specs: _specs,
              price: r'$99.00',
              period: 'day',
              isFavorite: true,
              onFavoriteChanged: (_) {},
              actionLabel: 'Rental Now',
              onAction: () {},
              density: AppDensity.compact,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          CarCard.horizontal(
            name: 'All New Terios',
            type: 'SUV',
            image: carImage(height: 64),
            specs: _specs,
            price: r'$74.00',
            period: 'day',
            isFavorite: false,
            onFavoriteChanged: (_) {},
            actionLabel: 'Rental Now',
            onAction: () {},
          ),
        ],
      ),
    );
  });
}
