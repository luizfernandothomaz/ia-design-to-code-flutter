import 'package:design_to_code/design_system/components/app_link/app_link.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

TextStyle _estilo(WidgetTester tester, String t) =>
    tester.widget<Text>(find.text(t)).style!;

void main() {
  testWidgets('tons: primary semibold, muted medium, strong semibold', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        Column(
          children: [
            AppLink(label: 'View All', onTap: () {}),
            AppLink(label: 'Events', onTap: () {}, tone: AppLinkTone.muted),
            AppLink(label: 'Terms', onTap: () {}, tone: AppLinkTone.strong),
          ],
        ),
      ),
    );
    expect(_estilo(tester, 'View All').color, AppColors.primary);
    expect(_estilo(tester, 'View All').fontWeight, AppFontWeights.semibold);
    expect(_estilo(tester, 'Events').color, AppColors.textMuted);
    expect(_estilo(tester, 'Events').fontWeight, AppFontWeights.medium);
    expect(_estilo(tester, 'Terms').color, AppColors.textPrimary);
    for (final t in ['View All', 'Events', 'Terms']) {
      expect(_estilo(tester, t).fontSize, AppTextStyles.body.fontSize);
    }
  });

  testWidgets('toque chama onTap; semântica de link', (tester) async {
    var toques = 0;
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(
      wrap(AppLink(label: 'View All', onTap: () => toques++)),
    );
    await tester.tap(find.text('View All'));
    expect(toques, 1);
    expect(
      tester.getSemantics(find.byType(AppLink)),
      matchesSemantics(
        label: 'View All',
        isLink: true,
        hasEnabledState: true,
        isEnabled: true,
        hasTapAction: true,
      ),
    );
    handle.dispose();
  });

  testWidgets('small usa caption', (tester) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: AppLink(label: 'View All', onTap: null, small: true),
      ),
    );
    final style = tester.widget<Text>(find.text('View All')).style!;
    expect(style.fontSize, AppTextStyles.caption.semibold.fontSize);
    expect(style.color, AppColors.primary);
  });
}
