import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';

/// Logo MORENT (texto h3 bold em primary).
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.onTap});

  /// Normalmente abre a Home. null = só texto.
  final VoidCallback? onTap;

  static const text = 'MORENT';

  static final style = AppTextStyles.h3.bold.copyWith(color: AppColors.primary);

  @override
  Widget build(BuildContext context) {
    final label_ = Text(text, style: style);
    return Semantics(
      header: onTap == null,
      link: onTap != null,
      label: text,
      onTap: onTap,
      excludeSemantics: true,
      child: onTap == null
          ? label_
          : GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onTap,
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: label_,
              ),
            ),
    );
  }
}
