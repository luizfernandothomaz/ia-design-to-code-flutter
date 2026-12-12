import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';
import '../app_text_field/app_field_style.dart';

export '../app_text_field/app_field_style.dart' show AppFieldSize;

/// Caixa do checkbox. Desmarcado: borda `border`. Marcado: fundo primary + ✓ branco.
class AppCheckbox extends StatelessWidget {
  const AppCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    this.size = AppFieldSize.regular,
  });

  final bool value;

  /// null = desabilitado.
  final ValueChanged<bool>? onChanged;
  final AppFieldSize size;

  static double boxSize(AppFieldSize size) => size == AppFieldSize.regular
      ? AppSizes.checkboxSize
      : AppSizes.checkboxSizeCompact;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      checked: value,
      enabled: onChanged != null,
      onTap: onChanged == null ? null : () => onChanged!(!value),
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onChanged == null ? null : () => onChanged!(!value),
        child: AppCheckboxBox(value: value, size: boxSize(size)),
      ),
    );
  }
}

/// Só o desenho da caixa, sem interação (usado pelo tile).
class AppCheckboxBox extends StatelessWidget {
  const AppCheckboxBox({super.key, required this.value, required this.size});

  final bool value;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: value ? AppColors.primary : null,
        borderRadius: AppRadius.buttonAll,
        border: Border.all(
          color: value ? AppColors.primary : AppColors.border,
          width: AppSizes.controlBorderWidth,
        ),
      ),
      child: value ? const CustomPaint(painter: _CheckPainter()) : null,
    );
  }
}

class _CheckPainter extends CustomPainter {
  const _CheckPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final paint = Paint()
      ..color = AppColors.onPrimary
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.1
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final path = Path()
      ..moveTo(w * 0.27, w * 0.52)
      ..lineTo(w * 0.43, w * 0.67)
      ..lineTo(w * 0.73, w * 0.35);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_CheckPainter oldDelegate) => false;
}

/// Linha de confirmação (Confirmation): fundo muted, caixa + texto; toda a linha é clicável.
class AppCheckboxTile extends StatelessWidget {
  const AppCheckboxTile({
    super.key,
    required this.value,
    required this.onChanged,
    required this.label,
    this.size = AppFieldSize.regular,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final String label;
  final AppFieldSize size;

  @override
  Widget build(BuildContext context) {
    final regular = size == AppFieldSize.regular;
    final text = (regular ? AppTextStyles.body : AppTextStyles.caption)
        .semibold
        .copyWith(color: AppColors.textPrimary);
    return Semantics(
      checked: value,
      enabled: onChanged != null,
      label: label,
      onTap: onChanged == null ? null : () => onChanged!(!value),
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onChanged == null ? null : () => onChanged!(!value),
        child: Container(
          constraints: const BoxConstraints(minHeight: AppSizes.inputHeight),
          padding: EdgeInsets.symmetric(
            horizontal: regular
                ? AppSizes.checkboxTilePaddingHorizontal
                : AppSizes.checkboxTilePaddingHorizontalCompact,
            vertical: AppSizes.checkboxTilePaddingVertical,
          ),
          decoration: const BoxDecoration(
            color: AppColors.surfaceMuted,
            borderRadius: AppRadius.inputAll,
          ),
          child: Row(
            children: [
              AppCheckboxBox(value: value, size: AppCheckbox.boxSize(size)),
              SizedBox(
                width: regular
                    ? AppSizes.checkboxTileGap
                    : AppSizes.checkboxTileGapCompact,
              ),
              Expanded(child: Text(label, style: text)),
            ],
          ),
        ),
      ),
    );
  }
}
