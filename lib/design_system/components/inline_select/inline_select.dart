import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';
import '../app_icon/app_icon.dart';

/// Seleção sem caixa: rótulo em cima, valor embaixo e seta à direita
/// (Locations / Kota Semarang ▾).
class InlineSelect extends StatelessWidget {
  const InlineSelect({
    super.key,
    required this.label,
    required this.value,
    required this.onTap,
  });

  final String label;
  final String value;
  final VoidCallback? onTap;

  static final labelStyle = AppTextStyles.body.bold.copyWith(
    color: AppColors.textPrimary,
  );
  static final valueStyle = AppTextStyles.caption.medium.copyWith(
    color: AppColors.textSecondary,
  );

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: '$label: $value',
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(label, style: labelStyle),
            const SizedBox(height: AppSizes.inlineSelectValueGap),
            Row(
              children: [
                Expanded(child: Text(value, style: valueStyle)),
                const AppIcon(AppIcons.arrowDown1Linear, size: AppSizes.iconSm),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// [InlineSelect]s lado a lado, em colunas iguais, separados por uma
/// divisória vertical a [AppSizes.inlineSelectColumnGap] de cada lado.
class InlineSelectRow extends StatelessWidget {
  const InlineSelectRow({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) ...[
              const SizedBox(width: AppSizes.inlineSelectColumnGap),
              Container(
                width: AppSizes.dividerThickness,
                color: AppColors.divider,
              ),
              const SizedBox(width: AppSizes.inlineSelectColumnGap),
            ],
            Expanded(child: children[i]),
          ],
        ],
      ),
    );
  }
}
