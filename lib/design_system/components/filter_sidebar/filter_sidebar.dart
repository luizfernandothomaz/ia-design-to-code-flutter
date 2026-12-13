import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';
import '../app_checkbox/app_checkbox.dart';

/// Barra lateral de filtros (Category web): largura fixa, fundo surface e
/// borda direita divider. Os grupos ficam a [AppSizes.filterGroupGap].
class FilterSidebar extends StatelessWidget {
  const FilterSidebar({super.key, required this.groups});

  final List<Widget> groups;

  static const decoration = BoxDecoration(
    color: AppColors.surface,
    border: Border(
      right: BorderSide(
        color: AppColors.divider,
        width: AppSizes.dividerThickness,
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSizes.filterSidebarWidth,
      padding: const EdgeInsets.all(AppSizes.filterPadding),
      decoration: decoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < groups.length; i++) ...[
            if (i > 0) const SizedBox(height: AppSizes.filterGroupGap),
            groups[i],
          ],
        ],
      ),
    );
  }
}

/// Página com a barra de filtros à esquerda: o fundo e a borda da barra vão
/// até o fim do conteúdo, mesmo quando o conteúdo é mais alto que os filtros.
/// (Sem IntrinsicHeight: o slider usa LayoutBuilder.)
class FilterSidebarLayout extends StatelessWidget {
  const FilterSidebarLayout({
    super.key,
    required this.sidebar,
    required this.child,
  });

  final FilterSidebar sidebar;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned(
          top: 0,
          bottom: 0,
          left: 0,
          width: AppSizes.filterSidebarWidth,
          child: DecoratedBox(decoration: FilterSidebar.decoration),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            sidebar,
            Expanded(child: child),
          ],
        ),
      ],
    );
  }
}

/// Grupo de filtros: título em overline (TYPE, CAPACITY, PRICE) e conteúdo.
class FilterGroup extends StatelessWidget {
  const FilterGroup({super.key, required this.title, required this.children});

  /// Mostrado em maiúsculas.
  final String title;
  final List<Widget> children;

  static final titleStyle = AppTextStyles.overline.semibold.copyWith(
    color: AppColors.textSecondary,
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          header: true,
          child: Text(title.toUpperCase(), style: titleStyle),
        ),
        const SizedBox(height: AppSizes.filterTitleGap),
        for (var i = 0; i < children.length; i++) ...[
          if (i > 0) const SizedBox(height: AppSizes.filterOptionGap),
          children[i],
        ],
      ],
    );
  }
}

/// Opção de filtro: checkbox, rótulo e contagem entre parênteses.
class FilterOption extends StatelessWidget {
  const FilterOption({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.count,
  });

  final String label;
  final int? count;
  final bool value;

  /// null = desabilitado.
  final ValueChanged<bool>? onChanged;

  static final labelStyle = AppTextStyles.h5.semibold.copyWith(
    color: AppColors.textMuted,
  );
  static final countStyle = AppTextStyles.h5.semibold.copyWith(
    color: AppColors.textSecondary,
  );

  /// Texto do valor abaixo do slider (ex.: "Max. $100.00").
  static final valueStyle = labelStyle;

  @override
  Widget build(BuildContext context) {
    final tap = onChanged == null ? null : () => onChanged!(!value);
    return Semantics(
      checked: value,
      enabled: onChanged != null,
      label: count == null ? label : '$label, $count',
      onTap: tap,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: tap,
        child: Row(
          children: [
            AppCheckboxBox(value: value, size: AppSizes.checkboxSize),
            const SizedBox(width: AppSizes.filterCheckboxGap),
            Flexible(
              child: Text.rich(
                TextSpan(
                  text: label,
                  style: labelStyle,
                  children: [
                    if (count != null)
                      TextSpan(text: ' ($count)', style: countStyle),
                  ],
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
