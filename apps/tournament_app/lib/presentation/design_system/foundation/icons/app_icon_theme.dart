import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/icons/app_icon_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/icons/app_glyph_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/theme/theme_extensions.dart';

/// Типизированная роль определяет размер иконки в теме.
enum AppIconSize {
  /// Размер для плотного интерфейса.
  small,

  /// Размер для элемента со средним визуальным весом.
  medium,

  /// Размер для обычного элемента управления.
  standard,

  /// Размер для крупного действия.
  large,

  /// Размер для иконки с максимальным визуальным приоритетом.
  display,

  /// Размер для иконки в центре главного блока.
  hero,
}

/// Типизированная роль определяет цвет иконки в теме.
enum AppIconTone {
  /// Цвет иконок основного содержимого.
  primary,

  /// Цвет вспомогательных иконок.
  secondary,

  /// Текст и иконки поверх основного акцентного фона.
  onAccent,

  /// Цвет иконки, обозначающей проблему или ошибку.
  error,
}

/// Размеры и цвета иконок для разных визуальных ролей.
class AppIconTheme {
  /// Создаёт элемент с переданными настройками отображения.
  const AppIconTheme({
    required this.extent,
    required this.color,
    required this.stroke,
    required this.grid,
  });

  /// Читает соответствующее расширение основной темы из переданного BuildContext.
  factory AppIconTheme.of(
    BuildContext context,
    AppIconSize size,
    AppIconTone tone,
  ) {
    final theme = Theme.of(context),
        iconMetrics = ThemeExtensions.require<AppIconMetrics>(
          Theme.of(context),
        ),
        glyphMetrics = ThemeExtensions.require<AppGlyphMetrics>(
          Theme.of(context),
        );
    return AppIconTheme(
      extent: switch (size) {
        AppIconSize.small => iconMetrics.small,
        AppIconSize.medium => iconMetrics.medium,
        AppIconSize.standard => iconMetrics.standard,
        AppIconSize.large => iconMetrics.large,
        AppIconSize.display => iconMetrics.display,
        AppIconSize.hero => iconMetrics.hero,
      },
      color: switch (tone) {
        AppIconTone.primary => theme.colorScheme.onSurface,
        AppIconTone.secondary => theme.colorScheme.onSurfaceVariant,
        AppIconTone.onAccent => theme.colorScheme.onPrimary,
        AppIconTone.error => theme.colorScheme.error,
      },
      stroke: glyphMetrics.stroke,
      grid: glyphMetrics.grid,
    );
  }

  /// Размер области, выделяемой иконке при построении раскладки.
  final double extent, stroke, grid;

  /// Цвет текущего образца или рисуемого элемента.
  final Color color;
}
