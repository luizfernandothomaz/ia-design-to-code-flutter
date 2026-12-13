import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';

class DonutSegment {
  const DonutSegment({required this.value, required this.color});

  final double value;
  final Color color;
}

/// Gráfico donut: segmentos proporcionais a partir do topo, no sentido
/// horário, com o total e uma legenda curta no centro.
class DonutChart extends StatelessWidget {
  const DonutChart({
    super.key,
    required this.segments,
    required this.centerValue,
    required this.centerLabel,
    this.semanticLabel,
  });

  final List<DonutSegment> segments;

  /// Ex.: "72,030".
  final String centerValue;

  /// Ex.: "Rental Car".
  final String centerLabel;
  final String? semanticLabel;

  static final valueStyle = AppTextStyles.h4.bold.copyWith(
    color: AppColors.textPrimary,
  );
  static final labelStyle = AppTextStyles.bodySmall.medium.copyWith(
    color: AppColors.textSecondary,
  );

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticLabel ?? '$centerValue $centerLabel',
      excludeSemantics: true,
      child: SizedBox.square(
        dimension: AppSizes.donutSize,
        child: CustomPaint(
          painter: DonutPainter(segments),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(centerValue, style: valueStyle),
                Text(centerLabel, style: labelStyle),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class DonutPainter extends CustomPainter {
  DonutPainter(this.segments);

  final List<DonutSegment> segments;

  @override
  void paint(Canvas canvas, Size size) {
    final total = segments.fold<double>(0, (sum, s) => sum + s.value);
    if (total <= 0) return;
    const thickness = AppSizes.donutThickness;
    final radius = (size.shortestSide - thickness) / 2;
    final rect = Rect.fromCircle(
      center: size.center(Offset.zero),
      radius: radius,
    );
    // Espaço entre segmentos medido no meio do anel.
    final gap = segments.length > 1 ? AppSizes.donutSegmentGap / radius : 0.0;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = thickness;
    var start = -math.pi / 2;
    for (final s in segments) {
      final sweep = s.value / total * 2 * math.pi;
      final drawn = math.max(0.0, sweep - gap);
      canvas.drawArc(
        rect,
        start + gap / 2,
        drawn,
        false,
        paint..color = s.color,
      );
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(DonutPainter oldDelegate) =>
      oldDelegate.segments != segments;
}

/// Linha da legenda: ponto colorido, rótulo e valor à direita.
class ChartLegendItem extends StatelessWidget {
  const ChartLegendItem({
    super.key,
    required this.color,
    required this.label,
    required this.value,
  });

  final Color color;
  final String label;
  final String value;

  static final labelStyle = AppTextStyles.bodySmall.medium.copyWith(
    color: AppColors.textSecondary,
  );
  static final valueStyle = AppTextStyles.bodySmall.semibold.copyWith(
    color: AppColors.textPrimary,
  );

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: AppSizes.chartLegendDotSize,
          height: AppSizes.chartLegendDotSize,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: AppSizes.chartLegendDotGap),
        Expanded(child: Text(label, style: labelStyle)),
        Text(value, style: valueStyle),
      ],
    );
  }
}
