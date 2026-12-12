@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/favorite_button/favorite_button.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

void main() {
  testWidgets('favorite_button', (tester) async {
    await expectGolden(
      tester,
      name: 'favorite_button',
      width: 200,
      const Row(
        children: [
          FavoriteButton(isFavorite: true, onChanged: null),
          SizedBox(width: AppSpacing.md),
          FavoriteButton(isFavorite: false, onChanged: null),
          SizedBox(width: AppSpacing.xxl),
          FavoriteButton(
            isFavorite: true,
            density: AppDensity.compact,
            onChanged: null,
          ),
          SizedBox(width: AppSpacing.md),
          FavoriteButton(
            isFavorite: false,
            density: AppDensity.compact,
            onChanged: null,
          ),
        ],
      ),
    );
  });
}
