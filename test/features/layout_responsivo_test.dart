import 'package:design_to_code/design_system/app_theme.dart';
import 'package:design_to_code/design_system/components/car_card/car_card.dart';
import 'package:design_to_code/design_system/components/car_detail_panel/car_detail_panel.dart';
import 'package:design_to_code/design_system/components/car_gallery/car_gallery.dart';
import 'package:design_to_code/design_system/components/donut_chart/donut_chart.dart';
import 'package:design_to_code/design_system/components/rental_details_card/rental_details_card.dart';
import 'package:design_to_code/design_system/components/rental_summary_card/rental_summary_card.dart';
import 'package:design_to_code/design_system/components/form_section/form_section.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:design_to_code/features/category/category/category_mock.dart';
import 'package:design_to_code/features/category/category/category_screen.dart';
import 'package:design_to_code/features/dashboard/dashboard/dashboard_mock.dart';
import 'package:design_to_code/features/dashboard/dashboard/dashboard_screen.dart';
import 'package:design_to_code/features/detail/detail/detail_mock.dart';
import 'package:design_to_code/features/detail/detail/detail_screen.dart';
import 'package:design_to_code/features/home/home/home_mock.dart';
import 'package:design_to_code/features/home/home/home_screen.dart';
import 'package:design_to_code/features/payment/payment/payment_mock.dart';
import 'package:design_to_code/features/payment/payment/payment_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Comportamento abaixo de 1440 (change layout-responsivo): sem estouro em
/// nenhuma largura; grades perdem colunas; abaixo de 1280, colunas lado a
/// lado empilham; abaixo de 1024, a tela mantém 1024 e rola na horizontal.
final _telas = <String, Widget Function()>{
  'home': () => HomeScreen(data: homeMock),
  'category': () => CategoryScreen(data: categoryMock),
  'detail': () => DetailScreen(data: detailMock),
  'payment': () => PaymentScreen(data: paymentMock),
  'dashboard': () => DashboardScreen(data: dashboardMock),
};

Future<void> _abrir(WidgetTester tester, Widget tela, double width) async {
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = Size(width, 900);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(MaterialApp(theme: AppTheme.light, home: tela));
}

/// Colunas da primeira linha de cards.
int _colunas(WidgetTester tester) {
  final cards = find.byType(CarCard);
  final y = tester.getTopLeft(cards.first).dy;
  return cards.evaluate().where((e) {
    final box = e.renderObject! as RenderBox;
    return box.localToGlobal(Offset.zero).dy == y;
  }).length;
}

void main() {
  for (final width in [1280.0, 1024.0, 768.0, 400.0]) {
    for (final tela in _telas.entries) {
      testWidgets('${tela.key} em $width: sem estouro', (tester) async {
        await _abrir(tester, tela.value(), width);
        expect(tester.takeException(), isNull);
      });
    }
  }

  testWidgets('grades perdem colunas e cards respeitam a largura mínima', (
    tester,
  ) async {
    await _abrir(tester, HomeScreen(data: homeMock), 1440);
    expect(_colunas(tester), HomeScreen.columns);
    await _abrir(tester, HomeScreen(data: homeMock), 1024);
    expect(_colunas(tester), lessThan(HomeScreen.columns));
    for (final e in find.byType(CarCard).evaluate()) {
      expect(
        (e.renderObject! as RenderBox).size.width,
        greaterThanOrEqualTo(AppSizes.carCardMinWidth),
      );
    }
  });

  testWidgets('Detail abaixo de 1280: painel embaixo da galeria', (
    tester,
  ) async {
    await _abrir(tester, DetailScreen(data: detailMock), 1100);
    expect(
      tester.getTopLeft(find.byType(CarDetailPanel)).dy,
      greaterThan(tester.getBottomLeft(find.byType(CarGallery)).dy),
    );
  });

  testWidgets('Payment abaixo de 1280: resumo acima do formulário', (
    tester,
  ) async {
    await _abrir(tester, PaymentScreen(data: paymentMock), 1100);
    expect(
      tester.getBottomLeft(find.byType(RentalSummaryCard)).dy,
      lessThan(tester.getTopLeft(find.byType(FormSection).first).dy),
    );
  });

  testWidgets('Dashboard abaixo de 1280: cards empilhados', (tester) async {
    await _abrir(tester, DashboardScreen(data: dashboardMock), 1100);
    expect(
      tester.getTopLeft(find.byType(DonutChart)).dy,
      greaterThan(tester.getBottomLeft(find.byType(RentalDetailsCard)).dy),
    );
  });

  testWidgets('abaixo de 1024: largura mínima com rolagem horizontal', (
    tester,
  ) async {
    await _abrir(tester, HomeScreen(data: homeMock), 800);
    final horizontal = find.byWidgetPredicate(
      (w) => w is SingleChildScrollView && w.scrollDirection == Axis.horizontal,
    );
    expect(horizontal, findsOneWidget);
    expect(
      tester.getSize(find.byType(CarCard).first).width,
      greaterThanOrEqualTo(AppSizes.carCardMinWidth),
    );
  });
}
