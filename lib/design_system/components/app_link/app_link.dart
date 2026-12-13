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
    this.small = false,
  });

  final String label;
  final VoidCallback? onTap;
  final AppLinkTone tone;

  /// Texto em caption (12) em vez de body (ex.: "View All" da Dashboard).
  final bool small;

  AppTextStyleSet get _set => small ? AppTextStyles.caption : AppTextStyles.body;

  TextStyle get style => switch (tone) {
        AppLinkTone.primary =>
          _set.semibold.copyWith(color: AppColors.primary),
        AppLinkTone.muted =>
          _set.medium.copyWith(color: AppColors.textMuted),
        AppLinkTone.strong =>
          _set.semibold.copyWith(color: AppColors.textPrimary),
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
