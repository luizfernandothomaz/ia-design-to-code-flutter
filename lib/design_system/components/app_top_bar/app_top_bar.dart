import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';
import '../app_logo/app_logo.dart';
import '../app_search_field/app_search_field.dart';

/// Barra do topo (web): logo, busca e ações à direita (botões redondos e
/// avatar), em fundo branco com borda inferior.
class AppTopBar extends StatelessWidget {
  const AppTopBar({
    super.key,
    required this.search,
    required this.actions,
  });

  /// Normalmente um [AppSearchField].
  final AppSearchField search;

  /// Botões redondos e avatar, da esquerda para a direita.
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.topBarPaddingHorizontal,
        vertical: AppSizes.topBarPaddingVertical,
      ),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(
          bottom: BorderSide(
            color: AppColors.divider,
            width: AppSizes.dividerThickness,
          ),
        ),
      ),
      child: Row(
        children: [
          const AppLogo(),
          const SizedBox(width: AppSizes.topBarLogoGap),
          Expanded(child: search),
          const SizedBox(width: AppSizes.topBarLogoGap),
          for (var i = 0; i < actions.length; i++) ...[
            if (i > 0) const SizedBox(width: AppSizes.topBarActionGap),
            actions[i],
          ],
        ],
      ),
    );
  }
}
