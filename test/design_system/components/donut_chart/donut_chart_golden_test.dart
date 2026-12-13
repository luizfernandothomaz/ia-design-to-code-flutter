@Tags(['golden'])
library;

import 'package:design_to_code/design_system/components/donut_chart/donut_chart.dart';
import 'package:design_to_code/design_system/tokens/app_tokens.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/golden.dart';

const _itens = [
  ('Sport Car', 17439.0, '17,439'),
  ('SUV', 9478.0, '9,478'),
  ('Coupe', 18197.0, '18,197'),
  ('Hatchback', 12510.0, '12,510'),
  ('MPV', 14406.0, '14,406'),
];

void main() {
  testWidgets('donut_chart', (tester) async {
    await expectGolden(
      tester,
      name: 'donut_chart',
      width: 560,
      Row(
        children: [
          DonutChart(
            segments: [
              for (var i = 0; i < _itens.length; i++)
                DonutSegment(
                  value: _itens[i].$2,
                  color: AppColors.chartSeries[i],
                ),
            ],
            centerValue: '72,030',
            centerLabel: 'Rental Car',
          ),
          const SizedBox(width: AppSizes.donutLegendGap),
          Expanded(
            child: SizedBox(
              height: AppSizes.donutSize,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  for (var i = 0; i < _itens.length; i++)
                    ChartLegendItem(
                      color: AppColors.chartSeries[i],
                      label: _itens[i].$1,
                      value: _itens[i].$3,
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  });
}
