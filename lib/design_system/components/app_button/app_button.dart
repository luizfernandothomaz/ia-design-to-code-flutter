import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../../tokens/app_tokens.dart';
import '../app_icon/app_icon.dart';
import 'app_button_style.dart';

export '../app_icon/app_icon.dart';
export 'app_button_style.dart';

/// Botão do design system (página Button do Figma).
///
/// - `onPressed == null` → desabilitado.
/// - Estados hover, pressed e focus (anel só com foco por teclado).
/// - [AppButton.icon] → só ícone, quadrado com lado = altura do tamanho.
class AppButton extends StatefulWidget {
  const AppButton({
    super.key,
    required String this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.size = AppButtonSize.medium,
    this.leadingIcon,
    this.trailingIcon,
    this.expand = false,
    this.focusNode,
    this.autofocus = false,
    this.statesController,
  })  : icon = null,
        semanticLabel = null;

  const AppButton.icon({
    super.key,
    required AppIcons this.icon,
    required String this.semanticLabel,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.size = AppButtonSize.medium,
    this.focusNode,
    this.autofocus = false,
    this.statesController,
  })  : label = null,
        leadingIcon = null,
        trailingIcon = null,
        expand = false;

  final String? label;
  final AppIcons? icon;
  final String? semanticLabel;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final AppButtonSize size;
  final AppIcons? leadingIcon;
  final AppIcons? trailingIcon;

  /// Ocupa toda a largura disponível (ex.: botões de formulário no mobile).
  final bool expand;

  final FocusNode? focusNode;
  final bool autofocus;

  /// Permite observar ou forçar estados (usado nos goldens).
  final WidgetStatesController? statesController;

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  WidgetStatesController? _ownController;

  WidgetStatesController get _states =>
      widget.statesController ?? (_ownController ??= WidgetStatesController());

  bool get _enabled => widget.onPressed != null;

  @override
  void initState() {
    super.initState();
    _states.update(WidgetState.disabled, !_enabled);
    _states.addListener(_rebuild);
  }

  @override
  void didUpdateWidget(AppButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.statesController != widget.statesController) {
      (oldWidget.statesController ?? _ownController)?.removeListener(_rebuild);
      _states.addListener(_rebuild);
    }
    _states.update(WidgetState.disabled, !_enabled);
    if (!_enabled) {
      _states
        ..update(WidgetState.pressed, false)
        ..update(WidgetState.hovered, false);
    }
  }

  @override
  void dispose() {
    _states.removeListener(_rebuild);
    _ownController?.dispose();
    super.dispose();
  }

  void _rebuild() => setState(() {});

  void _set(WidgetState state, bool value) => _states.update(state, value);

  void _activate() {
    if (_enabled) widget.onPressed!();
  }

  @override
  Widget build(BuildContext context) {
    final size = widget.size;
    final colors = AppButtonColors.resolve(widget.variant, _states.value);
    final isIconOnly = widget.icon != null;

    Widget icon(AppIcons i) =>
        AppIcon(i, size: size.iconSize, color: colors.foreground);

    final Widget content = isIconOnly
        ? icon(widget.icon!)
        : Row(
            mainAxisSize: widget.expand ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.leadingIcon != null) ...[
                icon(widget.leadingIcon!),
                const SizedBox(width: AppSizes.buttonIconGap),
              ],
              Flexible(
                child: Text(
                  widget.label!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: size.textStyle.copyWith(color: colors.foreground),
                ),
              ),
              if (widget.trailingIcon != null) ...[
                const SizedBox(width: AppSizes.buttonIconGap),
                icon(widget.trailingIcon!),
              ],
            ],
          );

    final box = Container(
      height: size.height,
      width: isIconOnly ? size.height : null,
      padding: isIconOnly
          ? null
          : EdgeInsets.symmetric(horizontal: size.paddingHorizontal),
      // Só centraliza quando a largura é dada (expand ou quadrado): com
      // `alignment`, o Container ocupa toda a largura livre do pai.
      alignment: widget.expand || isIconOnly ? Alignment.center : null,
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: AppRadius.buttonAll,
        // Borda sempre presente (transparente quando não há) para o tamanho
        // não mudar ao ganhar foco.
        border: Border.all(
          color: colors.border ?? const Color(0x00000000),
          width: AppSizes.focusBorderWidth,
        ),
      ),
      child: content,
    );

    return Semantics(
      button: true,
      enabled: _enabled,
      label: widget.semanticLabel,
      // Só ícone: a semântica dos filhos é excluída, então a ação de toque
      // precisa estar aqui (senão leitor de tela não aciona o botão).
      onTap: isIconOnly && _enabled ? _activate : null,
      excludeSemantics: isIconOnly,
      child: FocusableActionDetector(
        enabled: _enabled,
        focusNode: widget.focusNode,
        autofocus: widget.autofocus,
        mouseCursor:
            _enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
        shortcuts: const {
          SingleActivator(LogicalKeyboardKey.enter): ActivateIntent(),
          SingleActivator(LogicalKeyboardKey.space): ActivateIntent(),
        },
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) {
              _activate();
              return null;
            },
          ),
        },
        onShowHoverHighlight: (v) => _set(WidgetState.hovered, v),
        onShowFocusHighlight: (v) => _set(WidgetState.focused, v),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: _enabled ? (_) => _set(WidgetState.pressed, true) : null,
          onTapUp: _enabled ? (_) => _set(WidgetState.pressed, false) : null,
          onTapCancel:
              _enabled ? () => _set(WidgetState.pressed, false) : null,
          onTap: _enabled ? _activate : null,
          child: box,
        ),
      ),
    );
  }
}
