import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';

/// Tom do link: `primary` ("View All"), `muted` (links do rodapé),
/// `strong` (links legais do rodapé).
enum AppLinkTone { primary, muted, strong }

/// Texto clicável, sem fundo.
class AppLink extends StatelessWidget {
  const AppLink({
    super.key,
    required this.label,
    required this.onTap,
    this.tone = AppLinkTone.primary,
  });

  final String label;
  final VoidCallback? onTap;
  final AppLinkTone tone;

  TextStyle get style => switch (tone) {
        AppLinkTone.primary =>
          AppTextStyles.body.semibold.copyWith(color: AppColors.primary),
        AppLinkTone.muted =>
          AppTextStyles.body.medium.copyWith(color: AppColors.textMuted),
        AppLinkTone.strong =>
          AppTextStyles.body.semibold.copyWith(color: AppColors.textPrimary),
      };

  @override
  Widget build(BuildContext context) {
    return Semantics(
      link: true,
      enabled: onTap != null,
      label: label,
      onTap: onTap,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: MouseRegion(
          cursor: onTap == null ? MouseCursor.defer : SystemMouseCursors.click,
          child: Text(label, style: style),
        ),
      ),
    );
  }
}
