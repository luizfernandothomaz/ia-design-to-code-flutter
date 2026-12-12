@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/car_spec_item/car_spec_item.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

void main() {
  testWidgets('car_spec_item', (tester) async {
    await expectGolden(
      tester,
      name: 'car_spec_item',
      width: 320,
      const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CarSpecItem(icon: AppIcons.gasStationBold, label: '90L'),
              SizedBox(width: AppSpacing.md),
              CarSpecItem(icon: AppIcons.profile2UserBold, label: '2 People'),
            ],
          ),
          SizedBox(height: AppSpacing.md),
          Row(
            children: [
              CarSpecItem(
                icon: AppIcons.gasStationBold,
                label: '90L',
                density: AppDensity.compact,
              ),
              SizedBox(width: AppSpacing.md),
              CarSpecItem(
                icon: AppIcons.profile2UserBold,
                label: '2 People',
                density: AppDensity.compact,
              ),
            ],
          ),
        ],
      ),
    );
  });
}
