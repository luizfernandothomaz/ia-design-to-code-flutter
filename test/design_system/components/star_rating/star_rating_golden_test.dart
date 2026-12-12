@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/star_rating/star_rating.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

void main() {
  testWidgets('star_rating', (tester) async {
    await expectGolden(
      tester,
      name: 'star_rating',
      width: 200,
      const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StarRating(rating: 4),
          SizedBox(height: AppSpacing.md),
          StarRating(rating: 4, density: AppDensity.compact),
          SizedBox(height: AppSpacing.md),
          StarRating(rating: 0),
        ],
      ),
    );
  });
}
