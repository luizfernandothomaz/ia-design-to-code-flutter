@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/app_link/app_link.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

void main() {
  testWidgets('app_link', (tester) async {
    await expectGolden(
      tester,
      name: 'app_link',
      width: 200,
      const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppLink(label: 'View All', onTap: null),
          SizedBox(height: AppSpacing.md),
          AppLink(label: 'How it works', onTap: null, tone: AppLinkTone.muted),
          SizedBox(height: AppSpacing.md),
          AppLink(
            label: 'Privacy & Policy',
            onTap: null,
            tone: AppLinkTone.strong,
          ),
        ],
      ),
    );
  });
}
