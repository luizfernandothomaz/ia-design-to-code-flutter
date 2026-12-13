import 'package:design_to_code/design_system/components/app_layout/app_layout.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _box(int i) => SizedBox(key: Key('item-$i'), height: 40);

Future<void> _janela(WidgetTester tester, double width, Widget child) async {
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = Size(width, 800);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(MaterialApp(home: Scaffold(body: child)));
}

void main() {
  group('AppResponsiveGrid', () {
    const grid = AppResponsiveGrid(maxColumns: 4, gap: 32, children: []);

    test('colunas pela largura mínima do item, até maxColumns', () {
      const m = AppSizes.carCardMinWidth;
      expect(grid.columnsFor(4 * m + 3 * 32), 4);
      expect(grid.columnsFor(4 * m + 3 * 32 - 1), 3);
      expect(grid.columnsFor(2000), 4);
      expect(grid.columnsFor(100), 1);
    });

    testWidgets('itens em linhas de colunas iguais com gap', (tester) async {
      await _janela(
        tester,
        1440,
        Align(
          alignment: Alignment.topLeft,
          child: SizedBox(
            width: 2 * AppSizes.carCardMinWidth + 32,
            child: AppResponsiveGrid(
              maxColumns: 4,
              gap: 32,
              children: [for (var i = 0; i < 3; i++) _box(i)],
            ),
          ),
        ),
      );
      final a = tester.getRect(find.byKey(const Key('item-0')));
      final b = tester.getRect(find.byKey(const Key('item-1')));
      final c = tester.getRect(find.byKey(const Key('item-2')));
      expect(a.width, AppSizes.carCardMinWidth);
      expect(b.left - a.right, 32);
      expect(c.top - a.bottom, 32);
      expect(c.left, a.left);
    });
  });

  group('AppMinWidth', () {
    testWidgets('largura suficiente: sem rolagem horizontal', (tester) async {
      await _janela(
        tester,
        AppBreakpoints.minimum,
        const AppMinWidth(child: SizedBox.expand(key: Key('c'))),
      );
      expect(find.byType(SingleChildScrollView), findsNothing);
      expect(
        tester.getSize(find.byKey(const Key('c'))).width,
        AppBreakpoints.minimum,
      );
    });

    testWidgets('janela estreita: mantém o mínimo e rola', (tester) async {
      await _janela(
        tester,
        600,
        const AppMinWidth(child: SizedBox.expand(key: Key('c'))),
      );
      expect(find.byType(SingleChildScrollView), findsOneWidget);
      expect(
        tester.getSize(find.byKey(const Key('c'))).width,
        AppBreakpoints.minimum,
      );
    });
  });

  testWidgets('AppLayout.isWide a partir de AppBreakpoints.wide', (
    tester,
  ) async {
    late bool wide;
    final probe = Builder(
      builder: (context) {
        wide = AppLayout.isWide(context);
        return const SizedBox();
      },
    );
    await _janela(tester, AppBreakpoints.wide, probe);
    expect(wide, isTrue);
    await _janela(tester, AppBreakpoints.wide - 1, probe);
    expect(wide, isFalse);
  });
}
