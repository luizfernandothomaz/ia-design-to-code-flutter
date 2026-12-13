@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/app_footer/app_footer.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

void main() {
  testWidgets('app_footer', (tester) async {
    await expectGolden(
      tester,
      name: 'app_footer',
      width: 1100,
      background: AppColors.background,
      const AppFooter(
        description:
            'Our vision is to provide convenience\nand help increase your sales business.',
        columns: [
          AppFooterColumn(
            title: 'About',
            links: [
              AppFooterLink('How it works'),
              AppFooterLink('Featured'),
              AppFooterLink('Partnership'),
              AppFooterLink('Bussiness Relation'),
            ],
          ),
          AppFooterColumn(
            title: 'Community',
            links: [
              AppFooterLink('Events'),
              AppFooterLink('Blog'),
              AppFooterLink('Podcast'),
              AppFooterLink('Invite a friend'),
            ],
          ),
          AppFooterColumn(
            title: 'Socials',
            links: [
              AppFooterLink('Discord'),
              AppFooterLink('Instagram'),
              AppFooterLink('Twitter'),
              AppFooterLink('Facebook'),
            ],
          ),
        ],
        copyright: '©2022 MORENT. All rights reserved',
        legalLinks: [
          AppFooterLink('Privacy & Policy'),
          AppFooterLink('Terms & Condition'),
        ],
      ),
    );
  });
}
