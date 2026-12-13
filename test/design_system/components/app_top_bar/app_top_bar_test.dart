import 'package:design_to_code/design_system/components/app_icon_button/app_icon_button.dart';
import 'package:design_to_code/design_system/components/app_logo/app_logo.dart';
import 'package:design_to_code/design_system/components/app_search_field/app_search_field.dart';
import 'package:design_to_code/design_system/components/app_top_bar/app_top_bar.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _bar() => MaterialApp(
  home: Scaffold(
    body: Align(
      alignment: Alignment.topCenter,
      child: AppTopBar(
        search: const AppSearchField(hint: 'Search something here'),
        actions: [
          for (final i in [AppIcons.heartBold, AppIcons.setting2Bold])
            AppIconButton(icon: i, semanticLabel: i.name, onPressed: () {}),
        ],
      ),
    ),
  ),
);

void main() {
  testWidgets('altura = linha mais alta (logo) + padding vertical + borda', (
    tester,
  ) async {
    await tester.pumpWidget(_bar());
    final logo = tester.getSize(find.byType(AppLogo)).height;
    expect(logo, greaterThanOrEqualTo(AppSizes.topBarControlSize));
    expect(
      tester.getSize(find.byType(AppTopBar)).height,
      logo + 2 * AppSizes.topBarPaddingVertical + AppSizes.dividerThickness,
    );
  });

  testWidgets('logo à esquerda, ações à direita com gap lg', (tester) async {
    await tester.pumpWidget(_bar());
    final bar = tester.getRect(find.byType(AppTopBar));
    expect(
      tester.getTopLeft(find.byType(AppLogo)).dx - bar.left,
      AppSizes.topBarPaddingHorizontal,
    );
    final botoes = find.byType(AppIconButton);
    expect(
      bar.right - tester.getTopRight(botoes.last).dx,
      AppSizes.topBarPaddingHorizontal,
    );
    expect(
      tester.getTopLeft(botoes.last).dx - tester.getTopRight(botoes.first).dx,
      AppSizes.topBarActionGap,
    );
    expect(
      tester.getTopLeft(find.byType(AppSearchField)).dx -
          tester.getTopRight(find.byType(AppLogo)).dx,
      AppSizes.topBarLogoGap,
    );
  });

  testWidgets('fundo surface com borda inferior divider', (tester) async {
    await tester.pumpWidget(_bar());
    final box =
        tester
                .widget<Container>(
                  find
                      .descendant(
                        of: find.byType(AppTopBar),
                        matching: find.byType(Container),
                      )
                      .first,
                )
                .decoration!
            as BoxDecoration;
    expect(box.color, AppColors.surface);
    expect((box.border! as Border).bottom.color, AppColors.divider);
  });

  testWidgets('sem busca: ações ficam à direita', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppTopBar(
            actions: [
              AppIconButton(
                icon: AppIcons.heartBold,
                semanticLabel: 'Favorites',
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
    expect(find.byType(AppSearchField), findsNothing);
    final bar = tester.getRect(find.byType(AppTopBar));
    expect(
      bar.right - tester.getTopRight(find.byType(AppIconButton)).dx,
      AppSizes.topBarPaddingHorizontal,
    );
    expect(
      tester.getTopLeft(find.byType(AppLogo)).dx - bar.left,
      AppSizes.topBarPaddingHorizontal,
    );
  });

  testWidgets('onLogoTap: toque no logo', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppTopBar(onLogoTap: () => taps++, actions: const []),
        ),
      ),
    );
    await tester.tap(find.byType(AppLogo));
    expect(taps, 1);
  });
}
