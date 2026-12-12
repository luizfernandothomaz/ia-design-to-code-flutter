import 'package:flutter/widgets.dart';
import 'package:vector_graphics/vector_graphics.dart';

import '../../tokens/app_tokens.dart';
import 'app_icons.dart';

export 'app_icons.dart';

/// Ícone do design system. Único jeito de desenhar ícone nas telas.
///
/// Sem [semanticLabel] o ícone é decorativo e fica fora da semântica.
class AppIcon extends StatelessWidget {
  const AppIcon(
    this.icon, {
    super.key,
    this.size = AppSizes.iconLg,
    this.color = AppColors.textPrimary,
    this.semanticLabel,
  });

  final AppIcons icon;

  /// Use `AppSizes.iconSm`, `AppSizes.iconMd` ou `AppSizes.iconLg`.
  final double size;

  /// Use uma cor de `AppColors`.
  final Color color;

  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: VectorGraphic(
        loader: AssetBytesLoader(icon.assetPath),
        width: size,
        height: size,
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
        semanticsLabel: semanticLabel,
        excludeFromSemantics: semanticLabel == null,
      ),
    );
  }
}
