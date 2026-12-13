import 'package:design_to_code/design_system/components/app_logo/app_logo.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

void main() {
  testWidgets('MORENT em h3 bold primary', (tester) async {
    await tester.pumpWidget(wrap(const AppLogo()));
    final style = tester.widget<Text>(find.text('MORENT')).style!;
    expect(style.fontSize, AppTextStyles.h3.fontSize);
    expect(style.fontWeight, AppFontWeights.bold);
    expect(style.color, AppColors.primary);
  });

  testWidgets('semântica: cabeçalho com o nome', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(wrap(const AppLogo()));
    expect(
      tester.getSemantics(find.byType(AppLogo)),
      matchesSemantics(label: 'MORENT', isHeader: true),
    );
    handle.dispose();
  });

  testWidgets('com onTap: toque chama e semântica de link', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Center(child: AppLogo(onTap: () => taps++)),
      ),
    );
    await tester.tap(find.byType(AppLogo));
    expect(taps, 1);
    expect(
      tester.getSemantics(find.byType(AppLogo)),
      matchesSemantics(label: 'MORENT', isLink: true, hasTapAction: true),
    );
  });
}
