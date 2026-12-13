@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/app_slider/app_slider.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

void main() {
  testWidgets('app_slider', (tester) async {
    await expectGolden(
      tester,
      name: 'app_slider',
      width: 296 + 2 * AppSpacing.xl,
      Column(
        children: [
          for (final v in [0.0, 0.76, 1.0]) ...[
            AppSlider(value: v, onChanged: (_) {}),
            const SizedBox(height: AppSpacing.xl),
          ],
          const AppSlider(value: 0.5, onChanged: null),
        ],
      ),
    );
  });
}
