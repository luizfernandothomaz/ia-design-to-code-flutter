import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../app_text_field/app_text_field.dart';

export '../app_text_field/app_field_style.dart';

/// Campo de cupom do Rental Summary: texto + ação ("Apply now") dentro do campo.
class AppPromoCodeField extends StatefulWidget {
  const AppPromoCodeField({
    super.key,
    required this.hint,
    required this.actionLabel,
    required this.onApply,
    this.controller,
    this.size = AppFieldSize.regular,
  });

  final String hint;
  final String actionLabel;

  /// Recebe o código digitado. null = ação desabilitada.
  final ValueChanged<String>? onApply;
  final TextEditingController? controller;
  final AppFieldSize size;

  @override
  State<AppPromoCodeField> createState() => _AppPromoCodeFieldState();
}

class _AppPromoCodeFieldState extends State<AppPromoCodeField> {
  TextEditingController? _own;

  TextEditingController get _controller =>
      widget.controller ?? (_own ??= TextEditingController());

  @override
  void dispose() {
    _own?.dispose();
    super.dispose();
  }

  void _apply() => widget.onApply?.call(_controller.text);

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      hint: widget.hint,
      controller: _controller,
      size: widget.size,
      textInputAction: TextInputAction.done,
      onSubmitted: widget.onApply == null ? null : (_) => _apply(),
      trailing: Semantics(
        button: true,
        enabled: widget.onApply != null,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onApply == null ? null : _apply,
          child: Text(widget.actionLabel, style: widget.size.labelStyle),
        ),
      ),
    );
  }
}
