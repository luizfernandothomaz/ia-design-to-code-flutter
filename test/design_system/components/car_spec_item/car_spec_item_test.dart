import 'package:design_to_code/design_system/components/car_spec_item/car_spec_item.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

void main() {
  testWidgets('regular: ícone Lg e texto bodySmall medium textSecondary', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(const CarSpecItem(icon: AppIcons.gasStationBold, label: '90L')),
    );
    final icon = tester.widget<AppIcon>(find.byType(AppIcon));
    expect(icon.size, AppSizes.carSpecIconSize);
    expect(icon.color, AppColors.textSecondary);
    final text = tester.widget<Text>(find.text('90L'));
    expect(text.style!.fontSize, AppTextStyles.bodySmall.fontSize);
    expect(text.style!.fontWeight, AppFontWeights.medium);
    expect(text.style!.color, AppColors.textSecondary);
  });

  testWidgets('compact: ícone Sm e texto caption', (tester) async {
    await tester.pumpWidget(
      wrap(
        const CarSpecItem(
          icon: AppIcons.profile2UserBold,
          label: '2 People',
          density: AppDensity.compact,
        ),
      ),
    );
    expect(
      tester.widget<AppIcon>(find.byType(AppIcon)).size,
      AppSizes.carSpecIconSizeCompact,
    );
    expect(
      tester.widget<Text>(find.text('2 People')).style!.fontSize,
      AppTextStyles.caption.fontSize,
    );
  });

  testWidgets('texto começa carSpecGap depois do ícone', (tester) async {
    await tester.pumpWidget(
      wrap(const CarSpecItem(icon: AppIcons.gasStationBold, label: '90L')),
    );
    final iconRight = tester.getTopRight(find.byType(AppIcon)).dx;
    final textLeft = tester.getTopLeft(find.text('90L')).dx;
    expect(textLeft - iconRight, AppSizes.carSpecGap);
  });
}
