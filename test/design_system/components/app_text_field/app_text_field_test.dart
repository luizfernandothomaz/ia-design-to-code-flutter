import 'package:design_to_code/design_system/components/app_text_field/app_text_field.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

BoxDecoration _box(WidgetTester tester) =>
    tester
            .widget<Container>(
              find.descendant(
                of: find.byType(AppFieldFrame),
                matching: find.byType(Container),
              ),
            )
            .decoration!
        as BoxDecoration;

void main() {
  group('AppFieldSize', () {
    test('regular = web, compact = mobile', () {
      expect(
        AppFieldSize.regular.paddingHorizontal,
        AppSizes.inputPaddingHorizontal,
      );
      expect(
        AppFieldSize.regular.labelStyle.fontSize,
        AppTextStyles.body.fontSize,
      );
      expect(
        AppFieldSize.regular.textStyle.fontSize,
        AppTextStyles.bodySmall.fontSize,
      );
      expect(
        AppFieldSize.compact.paddingHorizontal,
        AppSizes.inputPaddingHorizontalCompact,
      );
      expect(
        AppFieldSize.compact.labelStyle.fontSize,
        AppTextStyles.bodySmall.fontSize,
      );
      expect(
        AppFieldSize.compact.textStyle.fontSize,
        AppTextStyles.caption.fontSize,
      );
      expect(
        AppFieldSize.regular.labelStyle.fontWeight,
        AppFontWeights.semibold,
      );
      expect(AppFieldSize.regular.textStyle.fontWeight, AppFontWeights.medium);
      expect(AppFieldSize.regular.hintStyle.color, AppColors.placeholder);
    });
  });

  group('AppTextField', () {
    testWidgets('rótulo, hint, altura 56 e fundo muted', (tester) async {
      await tester.pumpWidget(
        wrap(const AppTextField(label: 'Name', hint: 'Your name')),
      );

      expect(find.text('Name'), findsOneWidget);
      expect(find.text('Your name'), findsOneWidget);
      final box = find.descendant(
        of: find.byType(AppFieldFrame),
        matching: find.byType(Container),
      );
      expect(tester.getSize(box).height, AppSizes.inputHeight);
      expect(_box(tester).color, AppColors.surfaceMuted);
      expect(_box(tester).borderRadius, AppRadius.inputAll);
      expect(
        tester.getTopLeft(box).dy - tester.getBottomLeft(find.text('Name')).dy,
        AppSizes.inputLabelGap,
      );
    });

    testWidgets('digitar chama onChanged', (tester) async {
      String? valor;
      await tester.pumpWidget(
        wrap(AppTextField(hint: 'Your name', onChanged: (v) => valor = v)),
      );
      await tester.enterText(find.byType(TextField), 'Ana');
      expect(valor, 'Ana');
    });

    testWidgets('fundo surface sobre painel muted', (tester) async {
      await tester.pumpWidget(
        wrap(
          const AppTextField(
            hint: 'Card number',
            background: AppFieldBackground.surface,
          ),
        ),
      );
      expect(_box(tester).color, AppColors.surface);
    });
  });
}
