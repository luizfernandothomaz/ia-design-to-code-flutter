import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';

/// Foto redonda do usuário.
class AppAvatar extends StatelessWidget {
  const AppAvatar({
    super.key,
    required this.image,
    required this.semanticLabel,
    this.onTap,
    this.size = AppSizes.avatarSize,
  });

  final ImageProvider image;
  final String semanticLabel;
  final VoidCallback? onTap;

  /// [AppSizes.avatarSize] (barra do topo) ou [AppSizes.avatarSizeLarge]
  /// (reviews).
  final double size;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: onTap != null,
      image: onTap == null,
      label: semanticLabel,
      onTap: onTap,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        child: ClipOval(
          child: Image(
            image: image,
            width: size,
            height: size,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
