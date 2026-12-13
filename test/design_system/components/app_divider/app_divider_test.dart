import 'package:design_to_code/design_system/components/app_divider/app_divider.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

void main() {
  testWidgets('1 pt na cor divider, largura toda', (tester) async {
    await tester.pumpWidget(wrap(const AppDivider()));
    final size = tester.getSize(find.byType(AppDivider));
    expect(size.height, AppSizes.dividerThickness);
    expect(size.width, 400);
    expect(
      tester.widget<ColoredBox>(
        find.descendant(
          of: find.byType(AppDivider),
          matching: find.byType(ColoredBox),
        ),
      ).color,
      AppColors.divider,
    );
  });

  testWidgets('vertical: 1 pt de largura, altura do pai', (tester) async {
    await tester.pumpWidget(
      wrap(const SizedBox(height: 48, child: AppDivider.vertical())),
    );
    expect(
      tester.getSize(find.byType(AppDivider)),
      const Size(AppSizes.dividerThickness, 48),
    );
  });
}
