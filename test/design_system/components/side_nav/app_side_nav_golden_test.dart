@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/app_icon/app_icon.dart';
import 'package:design_to_code/design_system/components/side_nav/app_side_nav.dart';
import 'package:design_to_code/design_system/components/theme_toggle/app_theme_toggle.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

void main() {
  testWidgets('app_side_nav', (tester) async {
    await expectGolden(
      tester,
      name: 'app_side_nav',
      width: 340,
      background: AppColors.background,
      SizedBox(
        height: 620,
        child: Align(
          alignment: Alignment.topLeft,
          child: AppSideNav(
            sections: [
              AppSideNavSection(
                title: 'Main Menu',
                items: [
                  AppSideNavItem(
                    icon: AppIcons.home2Bold,
                    label: 'Dashboard',
                    selected: true,
                    onTap: () {},
                  ),
                  AppSideNavItem(
                    icon: AppIcons.carLinear,
                    label: 'Car Rent',
                    onTap: () {},
                  ),
                ],
              ),
              AppSideNavSection(
                title: 'Preferences',
                items: [
                  AppSideNavItem(
                    icon: AppIcons.briefcaseLinear,
                    label: 'Dark Mode',
                    trailing: AppThemeToggle(isDark: false, onChanged: (_) {}),
                  ),
                ],
              ),
            ],
            footer: const AppSideNavItem(
              icon: AppIcons.logoutLinear,
              label: 'Log Out',
            ),
          ),
        ),
      ),
    );
  });
}
