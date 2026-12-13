import 'package:design_to_code/design_system/components/app_divider/app_divider.dart';
import 'package:design_to_code/design_system/components/app_footer/app_footer.dart';
import 'package:design_to_code/design_system/components/app_link/app_link.dart';
import 'package:design_to_code/design_system/components/app_logo/app_logo.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _footer({VoidCallback? onTap}) => MaterialApp(
  home: Scaffold(
    body: SingleChildScrollView(
      child: AppFooter(
        description: 'Our vision is to provide convenience\nand help.',
        columns: [
          AppFooterColumn(
            title: 'About',
            links: [
              AppFooterLink('How it works', onTap: onTap),
              const AppFooterLink('Featured'),
            ],
          ),
          const AppFooterColumn(
            title: 'Socials',
            links: [AppFooterLink('Discord')],
          ),
        ],
        copyright: '©2022 MORENT. All rights reserved',
        legalLinks: const [
          AppFooterLink('Privacy & Policy'),
          AppFooterLink('Terms & Condition'),
        ],
      ),
    ),
  ),
);

void main() {
  testWidgets('logo, colunas, divisória e links legais', (tester) async {
    await tester.pumpWidget(_footer());
    expect(find.byType(AppLogo), findsOneWidget);
    expect(find.byType(AppDivider), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
    expect(find.text('©2022 MORENT. All rights reserved'), findsOneWidget);
    final tons = {
      for (final l in tester.widgetList<AppLink>(find.byType(AppLink)))
        l.label: l.tone,
    };
    expect(tons['How it works'], AppLinkTone.muted);
    expect(tons['Privacy & Policy'], AppLinkTone.strong);
  });

  testWidgets('título h5 semibold; descrição body medium textMuted', (
    tester,
  ) async {
    await tester.pumpWidget(_footer());
    final titulo = tester.widget<Text>(find.text('About')).style!;
    expect(titulo.fontSize, AppTextStyles.h5.fontSize);
    expect(titulo.fontWeight, AppFontWeights.semibold);
    final desc = tester.widget<Text>(find.textContaining('Our vision')).style!;
    expect(desc.color, AppColors.textMuted);
  });

  testWidgets('padding e espaços do rodapé', (tester) async {
    await tester.pumpWidget(_footer());
    final footer = tester.getRect(find.byType(AppFooter));
    expect(
      tester.getTopLeft(find.byType(AppLogo)).dx - footer.left,
      AppSizes.footerPadding,
    );
    expect(
      tester.getTopLeft(find.text('Featured')).dy -
          tester.getBottomLeft(find.text('How it works')).dy,
      AppSizes.footerLinkGap,
    );
    expect(
      footer.right - tester.getTopRight(find.text('Terms & Condition')).dx,
      AppSizes.footerPadding,
    );
  });

  testWidgets('link chama onTap', (tester) async {
    var toques = 0;
    await tester.pumpWidget(_footer(onTap: () => toques++));
    await tester.tap(find.text('How it works'));
    expect(toques, 1);
  });
}
