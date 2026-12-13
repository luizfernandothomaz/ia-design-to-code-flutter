import 'package:design_to_code/design_system/app_theme.dart';
import 'package:design_to_code/design_system/components/app_top_bar/app_top_bar.dart';
import 'package:design_to_code/design_system/components/donut_chart/donut_chart.dart';
import 'package:design_to_code/design_system/components/inline_select/inline_select.dart';
import 'package:design_to_code/design_system/components/rental_details_card/rental_details_card.dart';
import 'package:design_to_code/design_system/components/side_nav/app_side_nav.dart';
import 'package:design_to_code/design_system/components/theme_toggle/app_theme_toggle.dart';
import 'package:design_to_code/design_system/components/transaction_item/transaction_item.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:design_to_code/features/dashboard/dashboard/dashboard_mock.dart';
import 'package:design_to_code/features/dashboard/dashboard/dashboard_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

const _frame = Size(1440, 1024);

Future<void> _abrir(WidgetTester tester, {Size size = _frame}) async {
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = size;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light,
      home: DashboardScreen(data: dashboardMock),
    ),
  );
}

AppSideNavItem _item(WidgetTester tester, String id) =>
    tester.widget(find.byKey(Key('dashboard-nav-$id')));

void main() {
  testWidgets('blocos da Dashboard', (tester) async {
    await _abrir(tester);
    expect(find.byType(AppTopBar), findsOneWidget);
    expect(find.byType(AppSideNav), findsOneWidget);
    expect(find.byType(AppSideNavItem), findsNWidgets(10));
    expect(find.byType(RentalDetailsCard), findsOneWidget);
    expect(find.byType(InlineSelect), findsNWidgets(6));
    expect(find.byType(DonutChart), findsOneWidget);
    expect(find.byType(ChartLegendItem), findsNWidgets(5));
    expect(find.byType(TransactionItem), findsNWidgets(4));
  });

  testWidgets('layout: menu à esquerda, 2 colunas iguais até a base', (
    tester,
  ) async {
    await _abrir(tester);
    final nav = tester.getRect(find.byType(AppSideNav));
    final detalhes = tester.getRect(find.byType(RentalDetailsCard));
    final transacoes = tester.getRect(
      find.byKey(const Key('dashboard-transactions')),
    );
    expect(nav.width, AppSizes.sideNavWidth);
    expect(nav.bottom, _frame.height);
    expect(detalhes.left - nav.right, AppSizes.dashboardMargin);
    expect(transacoes.left - detalhes.right, AppSizes.dashboardColumnGap);
    expect(detalhes.width, transacoes.width);
    expect(_frame.height - detalhes.bottom, AppSizes.dashboardMargin);
    expect(transacoes.bottom, detalhes.bottom);
  });

  testWidgets('tocar num item do menu muda a seleção', (tester) async {
    await _abrir(tester);
    expect(_item(tester, 'dashboard').selected, isTrue);
    await tester.tap(find.text('Insight'));
    await tester.pump();
    expect(_item(tester, 'insight').selected, isTrue);
    expect(_item(tester, 'dashboard').selected, isFalse);
  });

  testWidgets('alternador de tema muda de estado', (tester) async {
    await _abrir(tester);
    final toggle = find.byKey(const Key('dashboard-theme'));
    expect(tester.widget<AppThemeToggle>(toggle).isDark, isFalse);
    await tester.tap(toggle);
    await tester.pump();
    expect(tester.widget<AppThemeToggle>(toggle).isDark, isTrue);
  });

  testWidgets('legenda e donut usam as cores de chartSeries', (tester) async {
    await _abrir(tester);
    final donut = tester.widget<DonutChart>(find.byType(DonutChart));
    expect([for (final s in donut.segments) s.color], AppColors.chartSeries);
    final legendas = tester.widgetList<ChartLegendItem>(
      find.byType(ChartLegendItem),
    );
    expect([for (final l in legendas) l.color], AppColors.chartSeries);
  });

  testWidgets('tela mais baixa: o conteúdo rola sem estourar', (tester) async {
    await _abrir(tester, size: const Size(1440, 700));
    expect(tester.takeException(), isNull);
    await tester.drag(find.byType(RentalDetailsCard), const Offset(0, -400));
    await tester.pump();
    expect(tester.takeException(), isNull);
  });
}
