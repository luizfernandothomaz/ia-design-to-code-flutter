@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/car_detail_panel/car_detail_panel.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

void main() {
  testWidgets('car_detail_panel', (tester) async {
    await expectGolden(
      tester,
      name: 'car_detail_panel',
      width: 492 + 2 * AppSpacing.xl,
      background: AppColors.background,
      SizedBox(
        height: 508,
        child: CarDetailPanel(
          name: 'Nissan GT - R',
          rating: 4,
          reviewsLabel: '440+ Reviewer',
          description:
              "NISMO has become the embodiment of Nissan's outstanding "
              'performance, inspired by the most unforgiving proving ground, '
              'the "race track".',
          specs: const [
            CarDetailSpec('Type Car', 'Sport'),
            CarDetailSpec('Capacity', '2 Person'),
            CarDetailSpec('Steering', 'Manual'),
            CarDetailSpec('Gasoline', '70L'),
          ],
          price: r'$80.00',
          oldPrice: r'$100.00',
          period: 'days',
          isFavorite: true,
          onFavoriteChanged: (_) {},
          actionLabel: 'Rent Now',
          onAction: () {},
        ),
      ),
    );
  });
}
