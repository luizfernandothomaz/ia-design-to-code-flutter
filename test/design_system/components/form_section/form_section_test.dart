import 'package:design_to_code/design_system/components/app_card/app_card.dart';
import 'package:design_to_code/design_system/components/form_section/form_section.dart';
import 'package:design_to_code/design_system/components/section_header/section_header.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

const _a = Key('a');
const _b = Key('b');
const _c = Key('c');

Widget _box(Key key) => SizedBox(key: key, height: 40);

Future<void> _pump(WidgetTester tester, Widget child) => tester.pumpWidget(
  MaterialApp(
    home: Scaffold(
      body: Align(
        alignment: Alignment.topLeft,
        child: SizedBox(width: 600, child: child),
      ),
    ),
  ),
);

void main() {
  testWidgets(
    'FormSection: card com cabeçalho e conteúdo a formSectionHeaderGap',
    (tester) async {
      await _pump(
        tester,
        FormSection(
          title: 'Billing Info',
          subtitle: 'Please enter your billing info',
          step: 'Step 1 of 4',
          child: _box(_a),
        ),
      );
      expect(find.byType(AppCard), findsOneWidget);
      expect(find.text('Billing Info'), findsOneWidget);
      expect(find.text('Step 1 of 4'), findsOneWidget);
      expect(
        tester.getTopLeft(find.byKey(_a)).dy -
            tester.getBottomLeft(find.byType(SectionHeader)).dy,
        AppSizes.formSectionHeaderGap,
      );
    },
  );

  testWidgets(
    'FormFieldRow: colunas iguais a formColumnGap; vaga vazia mantida',
    (tester) async {
      await _pump(tester, FormFieldRow(children: [_box(_a), _box(_b)]));
      final a = tester.getRect(find.byKey(_a));
      final b = tester.getRect(find.byKey(_b));
      expect(a.width, b.width);
      expect(b.left - a.right, AppSizes.formColumnGap);

      await _pump(tester, FormFieldRow(children: [_box(_c)]));
      expect(tester.getSize(find.byKey(_c)).width, a.width);
    },
  );

  testWidgets('FormFieldColumn: linhas a formRowGap', (tester) async {
    await _pump(tester, FormFieldColumn(children: [_box(_a), _box(_b)]));
    expect(
      tester.getTopLeft(find.byKey(_b)).dy -
          tester.getBottomLeft(find.byKey(_a)).dy,
      AppSizes.formRowGap,
    );
  });
}
