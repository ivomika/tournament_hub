import 'package:tournament_app/presentation/design_system/foundation/borders/app_focus_ring_painter.dart';
import 'package:tournament_app/presentation/design_system/foundation/borders/app_focus_ring_theme.dart';
import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/widgets/disclosure/app_disclosure_theme.dart';
import 'package:tournament_app/presentation/design_system/foundation/icons/app_icon.dart';
import 'package:tournament_app/presentation/design_system/foundation/icons/app_glyph.dart';

/// Показывает секцию, которая раскрывается по запросу пользователя.
class AppDisclosure extends StatefulWidget {
  /// Принимает внешнее состояние видимости и сообщает владельцу о запросе переключения.
  const AppDisclosure({
    required this.title,
    required this.expanded,
    required this.onToggle,
    required this.child,
    this.focusNode,
    super.key,
  });

  /// Подпись элемента, раскрывающего секцию.
  final String title;

  /// Определяет видимость содержимого. Состояние меняет внешний владелец.
  final bool expanded;

  /// Запрашивает изменение состояния раскрытия. При null переключение недоступно.
  final VoidCallback? onToggle;

  /// Содержимое, доступное в раскрытом состоянии.
  final Widget child;

  /// Узел фокуса активного элемента. При null используется внутренний узел Flutter.
  final FocusNode? focusNode;

  @override
  State<AppDisclosure> createState() => _DisclosureState();
}

class _DisclosureState extends State<AppDisclosure> {
  final _ownedFocus = FocusNode();
  FocusNode get _focus => widget.focusNode ?? _ownedFocus;

  @override
  void initState() {
    super.initState();
    _focus.addListener(_changed);
  }

  @override
  void didUpdateWidget(covariant AppDisclosure old) {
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
    final appearance = AppDisclosureTheme.of(context);
    return Padding(
      padding: appearance.padding,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: appearance.stretch,
        children: [
          Semantics(
            expanded: widget.expanded,
            child: CustomPaint(
              foregroundPainter: _focus.hasFocus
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
              child: TextButton(
                focusNode: _focus,
                onPressed: widget.onToggle,
                style: ButtonStyle(
                  padding: WidgetStatePropertyAll(appearance.buttonPadding),
                  minimumSize: WidgetStatePropertyAll(appearance.minSize),
                  overlayColor: WidgetStatePropertyAll(appearance.transparent),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(widget.title, style: appearance.titleStyle),
                    ),
                    SizedBox(width: appearance.gap),
                    RotatedBox(
                      quarterTurns: widget.expanded
                          ? appearance.turns
                          : appearance.turns - appearance.turns,
                      child: AppIcon(
                        AppGlyph.chevron,
                        color: appearance.titleStyle.color,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (widget.expanded)
            Padding(
              padding: appearance.bodyPadding,
              child: DefaultTextStyle(
                style: appearance.bodyStyle,
                child: widget.child,
              ),
            ),
        ],
      ),
    );
  }
}
