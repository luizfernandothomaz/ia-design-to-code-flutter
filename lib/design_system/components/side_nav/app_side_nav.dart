import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';
import '../app_icon/app_icon.dart';

/// Item do menu lateral: ícone + rótulo. Selecionado, fundo primary e texto
/// branco. [trailing] fica à direita (ex.: alternador de tema).
class AppSideNavItem extends StatelessWidget {
  const AppSideNavItem({
    super.key,
    required this.icon,
    required this.label,
    this.selected = false,
    this.onTap,
    this.trailing,
  });

  final AppIcons icon;
  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final Widget? trailing;

  Color get foreground =>
      selected ? AppColors.onPrimary : AppColors.textSecondary;

  TextStyle get labelStyle =>
      AppTextStyles.title.medium.copyWith(color: foreground);

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: onTap != null,
      selected: selected,
      label: label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: MouseRegion(
          cursor: onTap == null ? MouseCursor.defer : SystemMouseCursors.click,
          child: Container(
            height: AppSizes.sideNavItemHeight,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSizes.sideNavItemPadding,
            ),
            decoration: BoxDecoration(
              color: selected ? AppColors.primary : null,
              borderRadius: AppRadius.cardAll,
            ),
            child: Row(
              children: [
                AppIcon(icon, color: foreground),
                const SizedBox(width: AppSizes.sideNavIconGap),
                Expanded(
                  child: ExcludeSemantics(
                    child: Text(label, style: labelStyle),
                  ),
                ),
                ?trailing,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Grupo do menu: título em overline (MAIN MENU, PREFERENCES) e itens.
class AppSideNavSection extends StatelessWidget {
  const AppSideNavSection({
    super.key,
    required this.title,
    required this.items,
  });

  final String title;
  final List<Widget> items;

  static final titleStyle = AppTextStyles.overline.semibold.copyWith(
    color: AppColors.textDisabled,
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.sideNavItemPadding,
          ),
          child: Semantics(
            header: true,
            child: Text(title.toUpperCase(), style: titleStyle),
          ),
        ),
        const SizedBox(height: AppSizes.sideNavTitleGap),
        for (var i = 0; i < items.length; i++) ...[
          if (i > 0) const SizedBox(height: AppSizes.sideNavItemGap),
          items[i],
        ],
      ],
    );
  }
}

/// Menu lateral da área admin: seções no topo e [footer] (ex.: Log Out)
/// encostado na base. Precisa de altura limitada (ocupa toda a altura).
class AppSideNav extends StatelessWidget {
  const AppSideNav({super.key, required this.sections, this.footer});

  final List<AppSideNavSection> sections;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final column = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < sections.length; i++) ...[
          if (i > 0) const SizedBox(height: AppSizes.sideNavSectionGap),
          sections[i],
        ],
        const Spacer(),
        ?footer,
      ],
    );
    return Container(
      width: AppSizes.sideNavWidth,
      color: AppColors.surface,
      // Ocupa a altura toda; se não couber, rola (footer vai para o fim).
      child: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSizes.sideNavPaddingHorizontal,
            AppSizes.sideNavPaddingTop,
            AppSizes.sideNavPaddingHorizontal,
            AppSizes.sideNavPaddingBottom,
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight:
                  constraints.maxHeight -
                  AppSizes.sideNavPaddingTop -
                  AppSizes.sideNavPaddingBottom,
            ),
            child: IntrinsicHeight(child: column),
          ),
        ),
      ),
    );
  }
}
