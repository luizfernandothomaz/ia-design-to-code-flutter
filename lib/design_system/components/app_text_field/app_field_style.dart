import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';

/// Regular = web; compact = mobile (texto menor e menos padding, mesma altura).
enum AppFieldSize {
  regular(
    paddingHorizontal: AppSizes.inputPaddingHorizontal,
    label: AppTextStyles.body,
    text: AppTextStyles.bodySmall,
  ),
  compact(
    paddingHorizontal: AppSizes.inputPaddingHorizontalCompact,
    label: AppTextStyles.bodySmall,
    text: AppTextStyles.caption,
  );

  const AppFieldSize({
    required this.paddingHorizontal,
    required this.label,
    required this.text,
  });

  final double paddingHorizontal;
  final AppTextStyleSet label;
  final AppTextStyleSet text;

  TextStyle get labelStyle => label.semibold.copyWith(color: AppColors.textPrimary);
  TextStyle get textStyle => text.medium.copyWith(color: AppColors.textPrimary);
  TextStyle get hintStyle => text.medium.copyWith(color: AppColors.placeholder);
}

/// Fundo do campo: `muted` no card branco; `surface` sobre um painel muted
/// (ex.: dados do cartão dentro do método de pagamento).
enum AppFieldBackground {
  muted(AppColors.surfaceMuted),
  surface(AppColors.surface);

  const AppFieldBackground(this.color);
  final Color color;
}

/// Rótulo opcional + caixa de 56 com fundo e raio do campo.
class AppFieldFrame extends StatelessWidget {
  const AppFieldFrame({
    super.key,
    required this.child,
    this.label,
    this.size = AppFieldSize.regular,
    this.background = AppFieldBackground.muted,
    this.paddingRight,
  });

  final Widget child;
  final String? label;
  final AppFieldSize size;
  final AppFieldBackground background;

  /// Padrão: igual ao padding esquerdo.
  final double? paddingRight;

  @override
  Widget build(BuildContext context) {
    final box = Container(
      height: AppSizes.inputHeight,
      padding: EdgeInsets.only(
        left: size.paddingHorizontal,
        right: paddingRight ?? size.paddingHorizontal,
      ),
      alignment: Alignment.centerLeft,
      decoration: BoxDecoration(
        color: background.color,
        borderRadius: AppRadius.inputAll,
      ),
      child: child,
    );
    if (label == null) return box;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label!, style: size.labelStyle),
        const SizedBox(height: AppSizes.inputLabelGap),
        box,
      ],
    );
  }
}
