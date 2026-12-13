import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';
import '../app_icon/app_icon.dart';

export '../app_icon/app_icon.dart';

/// Botão redondo com borda e ícone (barra do topo). [showBadge] mostra o
/// ponto de aviso no canto superior direito.
class AppIconButton extends StatelessWidget {
  const AppIconButton({
    super.key,
    required this.icon,
    required this.semanticLabel,
    required this.onPressed,
    this.showBadge = false,
  });

  final AppIcons icon;
  final String semanticLabel;
  final VoidCallback? onPressed;
  final bool showBadge;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      enabled: onPressed != null,
      label: showBadge ? '$semanticLabel, new' : semanticLabel,
      onTap: onPressed,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onPressed,
        child: SizedBox.square(
          dimension: AppSizes.iconButtonSize,
          child: Stack(
            children: [
              Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.divider,
                    width: AppSizes.controlBorderWidth,
                  ),
                ),
                child: AppIcon(icon, color: AppColors.textMuted),
              ),
              if (showBadge)
                const Positioned(
                  top: 0,
                  right: 0,
                  child: SizedBox.square(
                    dimension: AppSizes.badgeSize,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.error,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
