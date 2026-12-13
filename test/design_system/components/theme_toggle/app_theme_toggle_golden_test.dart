@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/theme_toggle/app_theme_toggle.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

void main() {
  testWidgets('app_theme_toggle', (tester) async {
    await expectGolden(
      tester,
      name: 'app_theme_toggle',
      width: 220,
      const Row(
        children: [
          AppThemeToggle(isDark: false, onChanged: null),
          SizedBox(width: AppSpacing.xl),
          AppThemeToggle(isDark: true, onChanged: null),
        ],
      ),
    );
  });
}
