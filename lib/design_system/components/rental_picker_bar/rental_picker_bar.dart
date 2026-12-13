import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';
import '../app_button/app_button.dart';

/// Como o botão de troca fica entre os painéis.
enum RentalPickerBarLayout {
  /// Home web: espaço [AppSizes.pickerSwapGap] de cada lado do botão.
  spaced,

  /// Category web: botão centralizado sobre um espaço de
  /// [AppSizes.pickerOverlapGap], cobrindo as bordas dos painéis.
  overlap,
}

/// Pick-Up e Drop-Off lado a lado, com o botão de troca no meio.
class RentalPickerBar extends StatelessWidget {
  const RentalPickerBar({
    super.key,
    required this.pickUp,
    required this.dropOff,
    required this.onSwap,
    this.layout = RentalPickerBarLayout.spaced,
    this.swapKey,
    this.swapSemanticLabel = 'Swap pick-up and drop-off',
  });

  final Widget pickUp;
  final Widget dropOff;
  final VoidCallback? onSwap;
  final RentalPickerBarLayout layout;

  /// Key do botão de troca (para testes da tela).
  final Key? swapKey;
  final String swapSemanticLabel;

  @override
  Widget build(BuildContext context) {
    final swap = AppButton.icon(
      key: swapKey,
      icon: AppIcons.arrow3Linear,
      semanticLabel: swapSemanticLabel,
      size: AppButtonSize.large,
      onPressed: onSwap,
    );
    return switch (layout) {
      RentalPickerBarLayout.spaced => Row(
        children: [
          Expanded(child: pickUp),
          const SizedBox(width: AppSizes.pickerSwapGap),
          swap,
          const SizedBox(width: AppSizes.pickerSwapGap),
          Expanded(child: dropOff),
        ],
      ),
      RentalPickerBarLayout.overlap => Stack(
        alignment: Alignment.center,
        children: [
          Row(
            children: [
              Expanded(child: pickUp),
              const SizedBox(width: AppSizes.pickerOverlapGap),
              Expanded(child: dropOff),
            ],
          ),
          swap,
        ],
      ),
    };
  }
}
