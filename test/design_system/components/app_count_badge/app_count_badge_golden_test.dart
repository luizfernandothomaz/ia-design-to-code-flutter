@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/app_count_badge/app_count_badge.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

void main() {
  testWidgets('app_count_badge', (tester) async {
    await expectGolden(
      tester,
      name: 'app_count_badge',
      width: 260,
      const Row(
        children: [
          AppCountBadge(count: 3),
          SizedBox(width: AppSpacing.sm),
          AppCountBadge(count: 13),
          SizedBox(width: AppSpacing.sm),
          AppCountBadge(count: 120),
        ],
      ),
    );
  });
}
