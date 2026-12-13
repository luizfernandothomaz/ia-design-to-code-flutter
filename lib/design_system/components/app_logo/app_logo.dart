import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';

/// Logo MORENT (texto h3 bold em primary).
class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  static const text = 'MORENT';

  static final style = AppTextStyles.h3.bold.copyWith(color: AppColors.primary);

  @override
  Widget build(BuildContext context) {
    return Semantics(
      header: true,
      label: text,
      excludeSemantics: true,
      child: Text(text, style: style),
    );
  }
}
