import 'package:flutter/material.dart';

import '../../tokens/app_tokens.dart';
import 'app_field_style.dart';

export 'app_field_style.dart';

/// Campo de texto do design system (Billing Info, dados do cartão).
class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    this.label,
    required this.hint,
    this.controller,
    this.onChanged,
    this.onSubmitted,
    this.keyboardType,
    this.textInputAction,
    this.obscureText = false,
    this.enabled = true,
    this.size = AppFieldSize.regular,
    this.background = AppFieldBackground.muted,
    this.trailing,
    this.focusNode,
  });

  final String? label;
  final String hint;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool obscureText;
  final bool enabled;
  final AppFieldSize size;
  final AppFieldBackground background;

  /// Conteúdo à direita dentro do campo (ex.: "Apply now" do cupom).
  final Widget? trailing;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    // Material transparente: o TextField funciona fora de um Scaffold.
    final field = Material(
      type: MaterialType.transparency,
      child: _textField(),
    );
    return AppFieldFrame(
      label: label,
      size: size,
      background: background,
      child: trailing == null
          ? field
          : Row(
              children: [
                Expanded(child: field),
                const SizedBox(width: AppSpacing.md),
                trailing!,
              ],
            ),
    );
  }

  Widget _textField() {
    return TextField(
      controller: controller,
      focusNode: focusNode,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      obscureText: obscureText,
      enabled: enabled,
      style: size.textStyle,
      cursorColor: AppColors.primary,
      decoration: InputDecoration.collapsed(
        hintText: hint,
        hintStyle: size.hintStyle,
      ).copyWith(filled: false),
    );
  }
}
