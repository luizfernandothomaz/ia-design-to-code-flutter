@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/app_icon/app_icon.dart';
import 'package:design_to_code/design_system/components/app_link/app_link.dart';
import 'package:design_to_code/design_system/components/card_title_bar/card_title_bar.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

void main() {
  testWidgets('card_title_bar', (tester) async {
    await expectGolden(
      tester,
      name: 'card_title_bar',
      width: 520,
      const Column(
        children: [
          CardTitleBar(
            title: 'Top 5 Car Rental',
            trailing: AppIcon(AppIcons.moreLinear),
          ),
          SizedBox(height: AppSpacing.xl),
          CardTitleBar(
            title: 'Recent Transaction',
            trailing: AppLink(label: 'View All', onTap: null, small: true),
          ),
        ],
      ),
    );
  });
}
