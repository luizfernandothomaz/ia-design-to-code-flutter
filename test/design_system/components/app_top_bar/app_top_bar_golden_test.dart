@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/app_avatar/app_avatar.dart';
import 'package:design_to_code/design_system/components/app_icon_button/app_icon_button.dart';
import 'package:design_to_code/design_system/components/app_search_field/app_search_field.dart';
import 'package:design_to_code/design_system/components/app_top_bar/app_top_bar.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';
import '../../../helpers/mock_images.dart';

void main() {
  testWidgets('app_top_bar', (tester) async {
    await expectGolden(
      tester,
      name: 'app_top_bar',
      width: 1100,
      background: AppColors.background,
      AppTopBar(
        search: AppSearchField(hint: 'Search something here', onFilter: () {}),
        actions: const [
          AppIconButton(
            icon: AppIcons.heartBold,
            semanticLabel: 'Favorites',
            onPressed: null,
          ),
          AppIconButton(
            icon: AppIcons.notificationBold,
            semanticLabel: 'Notifications',
            showBadge: true,
            onPressed: null,
          ),
          AppIconButton(
            icon: AppIcons.setting2Bold,
            semanticLabel: 'Settings',
            onPressed: null,
          ),
          AppAvatar(image: mockAvatar, semanticLabel: 'Profile'),
        ],
      ),
    );
  });

  testWidgets('app_top_bar_sem_busca', (tester) async {
    await expectGolden(
      tester,
      name: 'app_top_bar_sem_busca',
      width: 1100,
      background: AppColors.background,
      const AppTopBar(
        actions: [
          AppIconButton(
            icon: AppIcons.heartBold,
            semanticLabel: 'Favorites',
            onPressed: null,
          ),
          AppAvatar(image: mockAvatar, semanticLabel: 'Profile'),
        ],
      ),
    );
  });
}
