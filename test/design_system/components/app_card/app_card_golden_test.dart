@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/app_card/app_card.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

void main() {
  testWidgets('app_card', (tester) async {
    await expectGolden(
      tester,
      name: 'app_card',
      width: 360,
      background: AppColors.background,
      const Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppCard(child: Text('Regular (web): padding 24')),
          SizedBox(height: AppSpacing.md),
          AppCard(
            density: AppDensity.compact,
            child: Text('Compact (mobile): padding 16'),
          ),
        ],
      ),
    );
  });
}
