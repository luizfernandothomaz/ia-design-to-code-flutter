import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';
import '../app_density.dart';
import '../app_radio/app_radio.dart';

export '../app_density.dart';

/// Opção de método de pagamento: radio + nome + logo à direita, em fundo
/// muted. Selecionado, mostra [child] abaixo (ex.: dados do cartão).
class PaymentMethodTile extends StatelessWidget {
  const PaymentMethodTile({
    super.key,
    required this.label,
    required this.selected,
    required this.onSelected,
    this.trailing,
    this.child,
    this.density = AppDensity.regular,
  });

  final String label;
  final bool selected;

  /// null = desabilitado.
  final VoidCallback? onSelected;

  /// Logo do método (ex.: imagem do PayPal).
  final Widget? trailing;

  /// Conteúdo do método aberto; só aparece quando [selected].
  final Widget? child;
  final AppDensity density;

  double get padding => switch (density) {
        AppDensity.regular => AppSizes.paymentTilePadding,
        AppDensity.compact => AppSizes.paymentTilePaddingCompact,
      };

  double get contentGap => switch (density) {
        AppDensity.regular => AppSizes.paymentTileContentGap,
        AppDensity.compact => AppSizes.paymentTileContentGapCompact,
      };

  TextStyle get labelStyle => switch (density) {
        AppDensity.regular => AppTextStyles.body.semibold,
        AppDensity.compact => AppTextStyles.bodySmall.semibold,
      }.copyWith(color: AppColors.textPrimary);

  @override
  Widget build(BuildContext context) {
    final header = Semantics(
      inMutuallyExclusiveGroup: true,
      checked: selected,
      enabled: onSelected != null,
      label: label,
      onTap: onSelected,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onSelected,
        child: Row(
          children: [
            AppRadio(selected: selected, onSelected: null),
            const SizedBox(width: AppSizes.paymentTileRadioGap),
            Expanded(child: Text(label, style: labelStyle)),
            ?trailing,
          ],
        ),
      ),
    );

    final open = selected && child != null;
    // Fechado no web: altura do campo, conteúdo centralizado. Aberto ou
    // mobile: padding em volta.
    final fixedHeight = !open && density == AppDensity.regular;

    return Container(
      height: fixedHeight ? AppSizes.paymentTileHeight : null,
      padding: fixedHeight
          ? EdgeInsets.symmetric(horizontal: padding)
          : EdgeInsets.all(padding),
      alignment: fixedHeight ? Alignment.centerLeft : null,
      decoration: const BoxDecoration(
        color: AppColors.surfaceMuted,
        borderRadius: AppRadius.inputAll,
      ),
      child: open
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [header, SizedBox(height: contentGap), child!],
            )
          : header,
    );
  }
}
