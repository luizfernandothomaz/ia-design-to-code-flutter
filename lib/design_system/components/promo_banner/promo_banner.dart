import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';
import '../app_button/app_button.dart';

/// Cor do banner: `info` (azul claro, botão primary) ou `primary` (azul,
/// botão info).
enum PromoBannerTone {
  info(AppColors.info, AppButtonVariant.primary),
  primary(AppColors.primary, AppButtonVariant.info);

  const PromoBannerTone(this.background, this.buttonVariant);

  final Color background;
  final AppButtonVariant buttonVariant;
}

/// Banner promocional da Home: título, texto, botão e foto do carro embaixo.
/// Quebras de linha vêm do texto.
class PromoBanner extends StatelessWidget {
  const PromoBanner({
    super.key,
    required this.title,
    required this.text,
    required this.actionLabel,
    required this.onAction,
    required this.image,
    this.tone = PromoBannerTone.info,
  });

  final String title;
  final String text;
  final String actionLabel;
  final VoidCallback? onAction;

  /// Foto do carro (fundo transparente), centralizada embaixo.
  final Widget image;
  final PromoBannerTone tone;

  static final titleStyle =
      AppTextStyles.h3.semibold.copyWith(color: AppColors.onPrimary);
  static final textStyle =
      AppTextStyles.body.medium.copyWith(color: AppColors.onPrimary);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.bannerPadding),
      decoration: BoxDecoration(
        color: tone.background,
        borderRadius: AppRadius.cardAll,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(header: true, child: Text(title, style: titleStyle)),
          const SizedBox(height: AppSizes.bannerTitleGap),
          Text(text, style: textStyle),
          const SizedBox(height: AppSizes.bannerButtonGap),
          AppButton(
            label: actionLabel,
            onPressed: onAction,
            size: AppButtonSize.card,
            variant: tone.buttonVariant,
          ),
          Center(child: image),
        ],
      ),
    );
  }
}
