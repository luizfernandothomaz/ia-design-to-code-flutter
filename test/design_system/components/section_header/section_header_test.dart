import 'package:design_to_code/design_system/components/section_header/section_header.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

TextStyle _estilo(WidgetTester tester, String texto) =>
    tester.widget<Text>(find.text(texto)).style!;

const _header = SectionHeader(
  title: 'Billing Info',
  subtitle: 'Please enter your billing info',
  step: 'Step 1 of 4',
);

void main() {
  testWidgets('regular: título h5 bold, subtítulo e passo bodySmall', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(_header));
    expect(_estilo(tester, 'Billing Info').fontSize, AppTextStyles.h5.fontSize);
    expect(_estilo(tester, 'Billing Info').fontWeight, AppFontWeights.bold);
    expect(_estilo(tester, 'Billing Info').color, AppColors.textPrimary);
    for (final t in ['Please enter your billing info', 'Step 1 of 4']) {
      expect(_estilo(tester, t).fontSize, AppTextStyles.bodySmall.fontSize);
      expect(_estilo(tester, t).fontWeight, AppFontWeights.medium);
      expect(_estilo(tester, t).color, AppColors.textSecondary);
    }
  });

  testWidgets('regular: passo na linha do subtítulo, à direita', (
    tester,
  ) async {
    await tester.pumpWidget(wrap(_header));
    expect(
      tester.getBottomRight(find.text('Step 1 of 4')).dy,
      tester.getBottomLeft(find.text('Please enter your billing info')).dy,
    );
    expect(
      tester.getTopRight(find.text('Step 1 of 4')).dx,
      tester.getTopRight(find.byType(SectionHeader)).dx,
    );
  });

  testWidgets('compact: título body, passo na linha do título', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrap(
        const SectionHeader(
          title: 'Billing Info',
          subtitle: 'Please enter your billing info',
          step: 'Step 1 of 4',
          density: AppDensity.compact,
        ),
      ),
    );
    expect(_estilo(tester, 'Billing Info').fontSize, AppTextStyles.body.fontSize);
    expect(_estilo(tester, 'Step 1 of 4').fontSize, AppTextStyles.caption.fontSize);
    expect(
      tester.getTopLeft(find.text('Step 1 of 4')).dy,
      tester.getTopLeft(find.text('Billing Info')).dy,
    );
  });

  testWidgets('só título, sem subtítulo nem passo', (tester) async {
    await tester.pumpWidget(wrap(const SectionHeader(title: 'Reviews')));
    expect(find.byType(Text), findsOneWidget);
  });

  testWidgets('título é cabeçalho na semântica', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(wrap(_header));
    expect(
      tester.getSemantics(find.text('Billing Info')),
      matchesSemantics(label: 'Billing Info', isHeader: true),
    );
    handle.dispose();
  });
}
