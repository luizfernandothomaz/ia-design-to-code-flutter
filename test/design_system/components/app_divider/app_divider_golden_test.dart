@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/app_divider/app_divider.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

void main() {
  testWidgets('app_divider', (tester) async {
    await expectGolden(
      tester,
      name: 'app_divider',
      width: 240,
      const Column(
        children: [
          SizedBox(height: AppSpacing.md),
          AppDivider(),
          SizedBox(height: AppSpacing.md),
        ],
      ),
    );
  });
}
