import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/layouts/screen_layout/app_screen_layout_theme.dart';

/// Выделяет логическую секцию с помощью тематической поверхности.
class AppScreenTile extends StatelessWidget {
  /// Принимает содержимое, вариант поверхности и необязательное переопределение внутренних отступов.
  const AppScreenTile({
    required this.child,
    this.transparent = false,
    this.padding,
    this.raised = false,
    super.key,
  });

  /// В широкой раскладке заменяет цвет карточки цветом фона экрана.
  final bool transparent;

  /// В широкой раскладке выбирает приподнятый цвет карточки, если не используется фон экрана.
  final bool raised;
  Color _resolveBackground(AppScreenLayoutTheme theme) {
    if (!theme.desktop || transparent) return theme.background;
    if (raised) return theme.raised;
    return theme.surface;
  }

  /// Явные внутренние отступы. При null берётся отступ раскладки.
  final EdgeInsets? padding;

  /// Содержимое, которое размещается в этой области.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final appearance = AppScreenLayoutTheme.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: _resolveBackground(appearance),
        borderRadius: appearance.radius,
      ),
      child: Padding(padding: padding ?? appearance.tileInset, child: child),
    );
  }
}
