import 'package:design_to_code/design_system/components/donut_chart/donut_chart.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('tamanho donutSize, total e legenda no centro', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Center(
          child: DonutChart(
            segments: [
              DonutSegment(value: 3, color: AppColors.chartSeries[0]),
              DonutSegment(value: 1, color: AppColors.chartSeries[1]),
            ],
            centerValue: '72,030',
            centerLabel: 'Rental Car',
          ),
        ),
      ),
    );
    expect(
      tester.getSize(find.byType(DonutChart)),
      const Size.square(AppSizes.donutSize),
    );
    expect(
      tester.getSemantics(find.byType(DonutChart)),
      matchesSemantics(label: '72,030 Rental Car'),
    );
  });

  testWidgets('ChartLegendItem: ponto da cor, rótulo e valor', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 240,
            child: ChartLegendItem(
              color: AppPalette.info800,
              label: 'Sport Car',
              value: '17,439',
            ),
          ),
        ),
      ),
    );
    expect(find.text('Sport Car'), findsOneWidget);
    expect(find.text('17,439'), findsOneWidget);
    expect(tester.getTopRight(find.text('17,439')).dx, 240);
    final dot = tester.widget<Container>(find.byType(Container));
    expect((dot.decoration! as BoxDecoration).color, AppPalette.info800);
  });

  test('DonutPainter repinta só com segmentos novos', () {
    const s = [DonutSegment(value: 1, color: AppPalette.info500)];
    expect(DonutPainter(s).shouldRepaint(DonutPainter(s)), isFalse);
    expect(DonutPainter(s).shouldRepaint(DonutPainter(const [])), isTrue);
  });
}
