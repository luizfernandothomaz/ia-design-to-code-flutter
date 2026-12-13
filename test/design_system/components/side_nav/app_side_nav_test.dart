import 'package:design_to_code/design_system/components/app_icon/app_icon.dart';
import 'package:design_to_code/design_system/components/side_nav/app_side_nav.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _nav({VoidCallback? onTap}) => MaterialApp(
  home: Scaffold(
    body: Align(
      alignment: Alignment.topLeft,
      child: SizedBox(
        height: 700,
        child: AppSideNav(
          sections: [
            AppSideNavSection(
              title: 'Main Menu',
              items: [
                AppSideNavItem(
                  key: const Key('a'),
                  icon: AppIcons.home2Bold,
                  label: 'Dashboard',
                  selected: true,
                  onTap: onTap,
                ),
                AppSideNavItem(
                  key: const Key('b'),
                  icon: AppIcons.carLinear,
                  label: 'Car Rent',
                  onTap: onTap,
                ),
              ],
            ),
          ],
          footer: const AppSideNavItem(
            key: Key('c'),
            icon: AppIcons.logoutLinear,
            label: 'Log Out',
          ),
        ),
      ),
    ),
  ),
);

void main() {
  testWidgets('largura sideNavWidth; itens com altura e gap de token', (
    tester,
  ) async {
    await tester.pumpWidget(_nav());
    expect(
      tester.getSize(find.byType(AppSideNav)).width,
      AppSizes.sideNavWidth,
    );
    final a = tester.getRect(find.byKey(const Key('a')));
    final b = tester.getRect(find.byKey(const Key('b')));
    expect(a.height, AppSizes.sideNavItemHeight);
    expect(
      a.width,
      AppSizes.sideNavWidth - 2 * AppSizes.sideNavPaddingHorizontal,
    );
    expect(b.top - a.bottom, AppSizes.sideNavItemGap);
  });

  testWidgets('título em maiúsculas; footer encostado na base', (tester) async {
    await tester.pumpWidget(_nav());
    expect(find.text('MAIN MENU'), findsOneWidget);
    final nav = tester.getRect(find.byType(AppSideNav));
    expect(
      nav.bottom - tester.getRect(find.byKey(const Key('c'))).bottom,
      AppSizes.sideNavPaddingBottom,
    );
  });

  testWidgets('selecionado: fundo primary e rótulo onPrimary', (tester) async {
    await tester.pumpWidget(_nav());
    final item = tester.widget<AppSideNavItem>(find.byKey(const Key('a')));
    expect(item.labelStyle.color, AppColors.onPrimary);
    expect(
      tester
          .widget<AppSideNavItem>(find.byKey(const Key('b')))
          .labelStyle
          .color,
      AppColors.textSecondary,
    );
  });

  testWidgets('toque chama onTap', (tester) async {
    var taps = 0;
    await tester.pumpWidget(_nav(onTap: () => taps++));
    await tester.tap(find.text('Car Rent'));
    expect(taps, 1);
  });
}
