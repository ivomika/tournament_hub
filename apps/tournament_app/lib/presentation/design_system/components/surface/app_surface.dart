import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/components/surface/app_surface_theme.dart';

/// Оборачивает содержимое тематической подложкой со скруглением и отступами.
class AppSurface extends StatelessWidget {
  /// Создаёт поверхность для вложенного виджета с выбранной ролью и геометрией.
  const AppSurface({
    required this.child,
    this.tone = AppSurfaceTone.adaptive,
    this.theme,
    this.shape = AppSurfaceShape.panel,
    this.inset = AppSurfaceInset.standard,
    super.key,
  });

  /// Содержимое, которое размещается внутри подложки и отступов.
  final Widget child;

  /// Готовое оформление поверхности. При null вычисляется из текущей темы и выбранных вариантов.
  final AppSurfaceTheme? theme;

  /// Режим выбора базового или приподнятого цвета подложки.
  final AppSurfaceTone tone;

  /// Геометрия скругления поверхности.
  final AppSurfaceShape shape;

  /// Режим внутренних отступов поверх содержимого.
  final AppSurfaceInset inset;
  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? AppSurfaceTheme.of(context, tone, shape, inset);
    return DecoratedBox(
      decoration: BoxDecoration(color: theme.color, borderRadius: theme.radius),
      child: Padding(padding: theme.padding, child: child),
    );
  }
}
