import 'package:flutter/material.dart';

/// Размеры координатной сетки и толщины линий рисунка иконки.
class AppGlyphMetrics extends ThemeExtension<AppGlyphMetrics> {
  /// Создаёт набор с явно переданными параметрами для установки в теме.
  const AppGlyphMetrics({required this.stroke, required this.grid});

  /// Толщина штриха внутри координатной сетки рисунка.
  final double stroke, grid;
  @override
  AppGlyphMetrics copyWith({double? stroke, double? grid}) =>
      AppGlyphMetrics(stroke: stroke ?? this.stroke, grid: grid ?? this.grid);
  @override
  AppGlyphMetrics lerp(
    covariant AppGlyphMetrics? other,
    double interpolationAmount,
  ) {
    if (other == null) return this;
    return AppGlyphMetrics(
      stroke: stroke + (other.stroke - stroke) * interpolationAmount,
      grid: grid + (other.grid - grid) * interpolationAmount,
    );
  }
}
