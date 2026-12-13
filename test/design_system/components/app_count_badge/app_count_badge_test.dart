import 'package:design_to_code/design_system/components/app_count_badge/app_count_badge.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

void main() {
  testWidgets('altura 28, fundo primary, texto branco, largura pelo texto', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(const Row(children: [AppCountBadge(count: 13)])),
    );
    final size = tester.getSize(find.byType(AppCountBadge));
    expect(size.height, AppSizes.countBadgeHeight);
    expect(
      size.width,
      moreOrLessEquals(
        tester.getSize(find.text('13')).width +
            2 * AppSizes.countBadgePaddingHorizontal,
      ),
    );
    final box =
        tester.widget<Container>(find.byType(Container)).decoration!
            as BoxDecoration;
    expect(box.color, AppColors.primary);
    expect(box.borderRadius, AppRadius.buttonAll);
    final style = tester.widget<Text>(find.text('13')).style!;
    expect(style.color, AppColors.onPrimary);
    expect(style.fontSize, AppTextStyles.bodySmall.fontSize);
  });
}
