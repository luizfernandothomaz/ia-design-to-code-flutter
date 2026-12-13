import 'package:design_to_code/design_system/components/app_icon/app_icon.dart';
import 'package:design_to_code/design_system/components/app_note/app_note.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _note() => const MaterialApp(
  home: Scaffold(
    body: Align(
      alignment: Alignment.topLeft,
      child: AppNote(
        icon: AppIcons.shieldTickLinear,
        title: 'All your data are safe',
        text: 'We are using the most advanced security.',
      ),
    ),
  ),
);

void main() {
  testWidgets('ícone noteIconSize, título e texto empilhados', (tester) async {
    await tester.pumpWidget(_note());
    final icon = find.byType(AppIcon);
    expect(tester.getSize(icon).height, AppSizes.noteIconSize);
    final title = find.text('All your data are safe');
    final text = find.text('We are using the most advanced security.');
    expect(
      tester.getTopLeft(title).dy - tester.getBottomLeft(icon).dy,
      AppSizes.noteIconGap,
    );
    expect(
      tester.getTopLeft(text).dy - tester.getBottomLeft(title).dy,
      AppSizes.noteTitleGap,
    );
  });

  testWidgets('cores: título textPrimary, texto textSecondary', (tester) async {
    await tester.pumpWidget(_note());
    expect(
      tester.widget<Text>(find.text('All your data are safe')).style!.color,
      AppColors.textPrimary,
    );
    expect(
      tester
          .widget<Text>(find.text('We are using the most advanced security.'))
          .style!
          .color,
      AppColors.textSecondary,
    );
  });
}
