import 'package:tournament_app/presentation/design_system/foundation/borders/app_focus_ring_painter.dart';
import 'package:tournament_app/presentation/design_system/foundation/borders/app_focus_ring_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tournament_app/presentation/design_system/components/button/app_button_theme.dart';
import 'package:tournament_app/presentation/design_system/foundation/icons/app_icon.dart';
import 'package:tournament_app/presentation/design_system/foundation/icons/app_glyph.dart';
import 'package:tournament_app/presentation/design_system/foundation/layout/foundation_layout.dart';

/// Вызывает переданное действие и отображает текущее состояние кнопки по теме.
class AppButton extends StatefulWidget {
  /// Создаёт кнопку с заданной ролью, подписью и необязательным действием.
  const AppButton({
    required this.label,
    required this.onPressed,
    this.kind = AppButtonKind.primary,
    this.glyph,
    this.glyphLeading = false,
    this.fill = true,
    this.statesController,
    this.focusNode,
    this.autofocus = false,
    super.key,
  });

  /// Локализованная подпись, используемая также для доступности кнопок с иконкой.
  final String label;

  /// Обработчик активации. При null кнопка недоступна.
  final VoidCallback? onPressed;

  /// Вариант кнопки, который определяет размеры, палитру и форму.
  final AppButtonKind kind;

  /// Необязательная иконка. Круглый вариант показывает только иконку, а подпись использует для доступности.
  final AppGlyph? glyph;

  /// Заполняет доступную ширину, если тема варианта не требует фиксированного размера.
  final bool fill;

  /// Запрашивает клавиатурный фокус при первом показе, когда он доступен.
  final bool autofocus;

  /// Ставит иконку перед текстом по направлению чтения в вариантах с видимой подписью.
  final bool glyphLeading;

  /// Внешний контроллер визуальных состояний. Если не передан, виджет управляет состояниями сам.
  final WidgetStatesController? statesController;

  /// Внешний узел фокуса. При null фокусом управляет Flutter.
  final FocusNode? focusNode;
  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  late WidgetStatesController _states;
  bool get _owns => widget.statesController == null;
  @override
  void initState() {
    super.initState();
    _states = widget.statesController ?? WidgetStatesController();
    _states.addListener(_changed);
  }

  @override
  void didUpdateWidget(covariant AppButton old) {
    super.didUpdateWidget(old);
    if (old.statesController != widget.statesController) {
      _states.removeListener(_changed);
      if (old.statesController == null) _states.dispose();
      _states = widget.statesController ?? WidgetStatesController();
      _states.addListener(_changed);
    }
  }

  @override
  void dispose() {
    _states.removeListener(_changed);
    if (_owns) _states.dispose();
    super.dispose();
  }

  void _changed() => setState(_empty);
  void _empty() {}
  void _hover(bool value) => _states.update(WidgetState.hovered, value);
  void _focus(bool value) => _states.update(WidgetState.focused, value);
  void _down(TapDownDetails details) =>
      _states.update(WidgetState.pressed, true);
  void _up(TapUpDetails details) => _states.update(WidgetState.pressed, false);
  void _cancel() => _states.update(WidgetState.pressed, false);
  Object? _activate(ActivateIntent intent) {
    widget.onPressed?.call();
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final states = {
      ..._states.value,
      if (widget.onPressed == null) WidgetState.disabled,
    };
    final theme = AppButtonTheme.of(
      context,
      widget.kind,
      states,
      label: widget.label,
      glyphLeading: widget.glyphLeading,
    );
    return Semantics(
      button: true,
      enabled: widget.onPressed != null,
      label: widget.label,
      onTap: widget.onPressed,
      excludeSemantics: true,
      child: FocusableActionDetector(
        enabled: widget.onPressed != null,
        focusNode: widget.focusNode,
        autofocus: widget.autofocus,
        onShowHoverHighlight: _hover,
        onShowFocusHighlight: _focus,
        shortcuts: const {
          SingleActivator(LogicalKeyboardKey.enter): ActivateIntent(),
          SingleActivator(LogicalKeyboardKey.space): ActivateIntent(),
        },
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(onInvoke: _activate),
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onPressed,
          onTapDown: widget.onPressed == null ? null : _down,
          onTapUp: widget.onPressed == null ? null : _up,
          onTapCancel: _cancel,
          child: CustomPaint(
            foregroundPainter: states.contains(WidgetState.focused)
                ? AppFocusRingPainter(
                    AppFocusRingTheme(
                      color: theme.focusColor,
                      width: theme.focusWidth,
                      offset: theme.focusOffset,
                      radius: theme.radius,
                      capsule: theme.circular,
                      half: theme.half,
                    ),
                  )
                : null,
            child: SizedBox(
              width:
                  theme.width ??
                  (widget.fill
                      ? Theme.of(context)
                            .extension<FoundationLayout>()!
                            .fullWidth
                      : null),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: theme.background,
                  shape: theme.circular ? BoxShape.circle : BoxShape.rectangle,
                  borderRadius: theme.circular ? null : theme.radius,
                  boxShadow: theme.shadows,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: theme.height),
                  child: Padding(
                    padding: theme.padding,
                    child: Row(
                      mainAxisSize: widget.fill
                          ? MainAxisSize.max
                          : MainAxisSize.min,
                      mainAxisAlignment: theme.justify,
                      crossAxisAlignment: theme.cross,
                      children: [
                        if (widget.glyphLeading &&
                            widget.glyph != null &&
                            !theme.circular) ...[
                          AppIcon(widget.glyph!, color: theme.foreground),
                          SizedBox(width: theme.gap),
                        ],
                        if (!theme.circular)
                          Flexible(
                            child: Text(widget.label, style: theme.text),
                          ),
                        if (widget.glyph != null &&
                            (!widget.glyphLeading || theme.circular)) ...[
                          if (!theme.circular) SizedBox(width: theme.gap),
                          AppIcon(widget.glyph!, color: theme.foreground),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
