import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';

/// Slider de um valor entre [min] e [max]: trilho de 12 (parte ativa primary,
/// resto border) e polegar primary de 16 com anel branco de 4.
class AppSlider extends StatelessWidget {
  const AppSlider({
    super.key,
    required this.value,
    required this.onChanged,
    this.min = 0,
    this.max = 1,
    this.semanticLabel,
    this.semanticFormatter,
  }) : assert(min < max);

  final double value;
  final double min;
  final double max;

  /// null = desabilitado.
  final ValueChanged<double>? onChanged;
  final String? semanticLabel;

  /// Texto do valor para o leitor de tela (ex.: "Max. $100.00").
  /// null = porcentagem do intervalo.
  final String Function(double value)? semanticFormatter;

  static const double thumbOuterSize =
      AppSizes.sliderThumbSize + 2 * AppSizes.sliderThumbRing;

  /// Passo dos botões de acessibilidade (10% do intervalo).
  static const double _semanticStep = 0.1;

  double get _fraction => ((value - min) / (max - min)).clamp(0.0, 1.0);

  void _update(double dx, double width) {
    final usable = width - thumbOuterSize;
    final f = ((dx - thumbOuterSize / 2) / usable).clamp(0.0, 1.0);
    onChanged!(min + f * (max - min));
  }

  double _stepped(double direction) =>
      (value + direction * _semanticStep * (max - min)).clamp(min, max);

  String _describe(double v) =>
      semanticFormatter?.call(v) ??
      '${((v - min) / (max - min) * 100).round()}%';

  @override
  Widget build(BuildContext context) {
    final enabled = onChanged != null;
    return Semantics(
      slider: true,
      enabled: enabled,
      label: semanticLabel,
      value: _describe(value),
      increasedValue: _describe(_stepped(1)),
      decreasedValue: _describe(_stepped(-1)),
      onIncrease: enabled ? () => onChanged!(_stepped(1)) : null,
      onDecrease: enabled ? () => onChanged!(_stepped(-1)) : null,
      excludeSemantics: true,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final thumbLeft = _fraction * (width - thumbOuterSize);
          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapDown: enabled
                ? (d) => _update(d.localPosition.dx, width)
                : null,
            onHorizontalDragUpdate: enabled
                ? (d) => _update(d.localPosition.dx, width)
                : null,
            child: SizedBox(
              height: thumbOuterSize,
              width: width,
              child: Stack(
                alignment: Alignment.centerLeft,
                children: [
                  const _Track(color: AppColors.border),
                  FractionallySizedBox(
                    widthFactor: (thumbLeft + thumbOuterSize / 2) / width,
                    child: const _Track(color: AppColors.primary),
                  ),
                  Positioned(
                    left: thumbLeft,
                    child: Container(
                      width: thumbOuterSize,
                      height: thumbOuterSize,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.surface,
                          width: AppSizes.sliderThumbRing,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _Track extends StatelessWidget {
  const _Track({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    height: AppSizes.sliderTrackHeight,
    decoration: BoxDecoration(color: color, borderRadius: AppRadius.fullAll),
  );
}
