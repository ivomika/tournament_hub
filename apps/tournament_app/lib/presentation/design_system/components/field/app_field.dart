import 'package:tournament_app/presentation/design_system/foundation/borders/app_focus_ring_painter.dart';
import 'package:tournament_app/presentation/design_system/foundation/borders/app_focus_ring_theme.dart';
import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/components/field/app_field_theme.dart';
import 'package:tournament_app/presentation/design_system/foundation/icons/app_icon.dart';
import 'package:tournament_app/presentation/design_system/foundation/icons/app_glyph.dart';
export 'package:tournament_app/presentation/design_system/components/field/app_field_theme.dart'
    show AppFieldKind;

/// Редактирует текст внешнего контроллера и передаёт изменения вызывающей стороне. Проверку и сообщение об ошибке определяет экран.
class AppField extends StatefulWidget {
  /// Связывает поле с внешним контроллером и подписями, включая сообщение о внешней ошибке.
  const AppField({
    required this.label,
    required this.controller,
    this.kind = AppFieldKind.singleLine,
    this.enabled = true,
    this.readOnly = false,
    this.errorText,
    this.supportingText,
    this.focusNode,
    this.onChanged,
    this.onSubmitted,
    super.key,
  });

  /// Локализованная подпись элемента, передаваемая вызывающим экраном.
  final String label;

  /// Внешний контроллер текста и выделения. Его жизненным циклом управляет вызывающая сторона.
  final TextEditingController controller;

  /// Однострочная или многострочная форма ввода.
  final AppFieldKind kind;

  /// При false отключает взаимодействие и меняет оформление поля. Возможность изменения текста также зависит от readOnly.
  final bool enabled;

  /// Запрещает изменение текста в доступном поле.
  final bool readOnly;

  /// Локализованное сообщение ошибки. При наличии заменяет текст подсказки под полем.
  final String? errorText;

  /// Локализованная подсказка под полем, которая отображается при отсутствии ошибки.
  final String? supportingText;

  /// Внешний узел фокуса. При его отсутствии виджет создаёт собственный узел.
  final FocusNode? focusNode;

  /// Получает введённый пользователем текст. При null поле продолжает принимать ввод.
  final ValueChanged<String>? onChanged;

  /// Получает текущий текст при подтверждении ввода с клавиатуры. Может отсутствовать.
  final ValueChanged<String>? onSubmitted;
  @override
  State<AppField> createState() => _AppFieldState();
}

class _AppFieldState extends State<AppField> {
  final _ownedFocus = FocusNode();
  FocusNode get _focus => widget.focusNode ?? _ownedFocus;
  @override
  void initState() {
    super.initState();
    _focus.addListener(_changed);
  }

  @override
  void didUpdateWidget(covariant AppField old) {
    super.didUpdateWidget(old);
    if (old.focusNode != widget.focusNode) {
      (old.focusNode ?? _ownedFocus).removeListener(_changed);
      _focus.addListener(_changed);
    }
  }

  void _changed() {
    setState(_rebuild);
  }

  void _rebuild() {}
  @override
  void dispose() {
    _focus.removeListener(_changed);
    _ownedFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appearance = AppFieldTheme.of(
          context,
          widget.kind,
          widget.enabled,
          widget.errorText != null,
        ),
        multiline = widget.kind == AppFieldKind.multiline;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: appearance.crossAxis,
      children: [
        ExcludeSemantics(
          child: Text(widget.label, style: appearance.labelStyle),
        ),
        SizedBox(height: appearance.gap),
        CustomPaint(
          foregroundPainter: _focus.hasFocus && widget.enabled
              ? AppFocusRingPainter(
                  AppFocusRingTheme(
                    color: appearance.focusColor,
                    width: appearance.focusWidth,
                    offset: appearance.focusOffset,
                    radius: appearance.radius,
                    capsule: false,
                    half: appearance.half,
                  ),
                )
              : null,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: appearance.background,
              borderRadius: appearance.radius,
              border: Border.all(
                color: appearance.border,
                width: appearance.borderWidth,
              ),
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: appearance.minHeight),
              child: Padding(
                padding: appearance.padding,
                child: Align(
                  alignment: appearance.align,
                  heightFactor: multiline
                      ? null
                      : appearance.half + appearance.half,
                  child: Semantics(
                    label: widget.label,
                    child: TextField(
                      controller: widget.controller,
                      focusNode: _focus,
                      enabled: widget.enabled,
                      readOnly: widget.readOnly,
                      onChanged: widget.onChanged,
                      onSubmitted: widget.onSubmitted,
                      maxLines: multiline ? null : appearance.singleLine,
                      minLines: appearance.singleLine,
                      style: appearance.inputStyle,
                      cursorColor: appearance.foreground,
                      decoration: const InputDecoration(
                        isCollapsed: true,
                        border: InputBorder.none,
                      ),
                      keyboardType: multiline
                          ? TextInputType.multiline
                          : TextInputType.text,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        if (widget.errorText != null || widget.supportingText != null) ...[
          SizedBox(height: appearance.gap),
          Semantics(
            liveRegion: widget.errorText != null,
            child: Row(
              crossAxisAlignment: appearance.supportingCrossAxis,
              children: [
                if (widget.errorText != null) ...[
                  AppIcon(AppGlyph.alert, color: appearance.errorColor),
                  SizedBox(width: appearance.gap),
                ],
                Expanded(
                  child: Text(
                    widget.errorText ?? widget.supportingText!,
                    style: widget.errorText != null
                        ? appearance.errorStyle
                        : appearance.labelStyle,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
