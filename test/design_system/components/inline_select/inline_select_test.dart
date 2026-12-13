import 'package:design_to_code/design_system/components/inline_select/inline_select.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('rótulo, valor e toque', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 200,
            child: InlineSelect(
              label: 'Locations',
              value: 'Kota Semarang',
              onTap: () => taps++,
            ),
          ),
        ),
      ),
    );
    expect(
      tester.getTopLeft(find.text('Kota Semarang')).dy -
          tester.getBottomLeft(find.text('Locations')).dy,
      AppSizes.inlineSelectValueGap,
    );
    await tester.tap(find.byType(InlineSelect));
    expect(taps, 1);
    expect(
      tester.getSemantics(find.byType(InlineSelect)),
      matchesSemantics(
        label: 'Locations: Kota Semarang',
        isButton: true,
        hasTapAction: true,
      ),
    );
  });

  testWidgets('InlineSelectRow: colunas iguais com divisória a columnGap', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 600,
            child: InlineSelectRow(
              children: [
                for (final k in ['a', 'b', 'c'])
                  InlineSelect(key: Key(k), label: k, value: k, onTap: null),
              ],
            ),
          ),
        ),
      ),
    );
    final a = tester.getRect(find.byKey(const Key('a')));
    final b = tester.getRect(find.byKey(const Key('b')));
    expect(a.width, b.width);
    expect(
      b.left - a.right,
      2 * AppSizes.inlineSelectColumnGap + AppSizes.dividerThickness,
    );
  });
}
