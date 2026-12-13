@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/app_icon_button/app_icon_button.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

void main() {
  testWidgets('app_icon_button', (tester) async {
    await expectGolden(
      tester,
      name: 'app_icon_button',
      width: 240,
      const Row(
        children: [
          AppIconButton(
            icon: AppIcons.heartBold,
            semanticLabel: 'Favorites',
            onPressed: null,
          ),
          SizedBox(width: AppSpacing.lg),
          AppIconButton(
            icon: AppIcons.notificationBold,
            semanticLabel: 'Notifications',
            showBadge: true,
            onPressed: null,
          ),
          SizedBox(width: AppSpacing.lg),
          AppIconButton(
            icon: AppIcons.setting2Bold,
            semanticLabel: 'Settings',
            onPressed: null,
          ),
        ],
      ),
    );
  });
}
