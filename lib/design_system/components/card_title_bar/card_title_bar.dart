import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';

/// Título de card (h5 bold) com uma ação opcional à direita
/// (ex.: "View All", menu "•••").
class CardTitleBar extends StatelessWidget {
  const CardTitleBar({super.key, required this.title, this.trailing});

  final String title;
  final Widget? trailing;

  static final titleStyle = AppTextStyles.h5.bold.copyWith(
    color: AppColors.textPrimary,
  );

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Semantics(header: true, child: Text(title, style: titleStyle)),
        ),
        ?trailing,
      ],
    );
  }
}
