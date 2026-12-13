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

/// Banner promocional: título, texto, botão (opcional) e foto do carro
/// embaixo. Home: com botão. Detail: imagem principal da galeria, sem botão.
/// Quebras de linha vêm do texto.
class PromoBanner extends StatelessWidget {
  const PromoBanner({
    super.key,
    required this.title,
    required this.text,
    required this.image,
    this.actionLabel,
    this.onAction,
    this.tone = PromoBannerTone.info,
    this.expand = false,
  });

  final String title;
  final String text;

  /// null = sem botão.
  final String? actionLabel;
  final VoidCallback? onAction;

  /// true = ocupa a altura dada pelo pai, com a foto encostada embaixo.
  final bool expand;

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
        mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(header: true, child: Text(title, style: titleStyle)),
          const SizedBox(height: AppSizes.bannerTitleGap),
          Text(text, style: textStyle),
          if (actionLabel != null) ...[
            const SizedBox(height: AppSizes.bannerButtonGap),
            AppButton(
              label: actionLabel!,
              onPressed: onAction,
              size: AppButtonSize.card,
              variant: tone.buttonVariant,
            ),
          ],
          if (expand)
            Expanded(
              child: Align(alignment: Alignment.bottomCenter, child: image),
            )
          else
            Center(child: image),
        ],
      ),
    );
  }
}
