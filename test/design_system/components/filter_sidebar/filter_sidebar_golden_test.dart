@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/app_slider/app_slider.dart';
import 'package:design_to_code/design_system/components/filter_sidebar/filter_sidebar.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

FilterOption _o(String label, int count, [bool value = false]) =>
    FilterOption(label: label, count: count, value: value, onChanged: (_) {});

void main() {
  testWidgets('filter_sidebar', (tester) async {
    await expectGolden(
      tester,
      name: 'filter_sidebar',
      width: AppSizes.filterSidebarWidth + AppSpacing.xl,
      background: AppColors.background,
      Align(
        alignment: Alignment.topLeft,
        child: FilterSidebar(
          groups: [
            FilterGroup(
              title: 'Type',
              children: [
                _o('Sport', 10, true),
                _o('SUV', 12, true),
                _o('MPV', 16),
                const FilterOption(
                  label: 'Sedan',
                  count: 20,
                  value: false,
                  onChanged: null,
                ),
              ],
            ),
            FilterGroup(
              title: 'Capacity',
              children: [_o('2 Person', 10, true), _o('4 Person', 14)],
            ),
            FilterGroup(
              title: 'Price',
              children: [
                AppSlider(value: 100, max: 130, onChanged: (_) {}),
                Padding(
                  padding: const EdgeInsets.only(top: AppSizes.filterValueGap),
                  child: Text(r'Max. $100.00', style: FilterOption.valueStyle),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  });
}
