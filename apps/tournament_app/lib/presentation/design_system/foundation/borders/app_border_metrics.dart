import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

/// Толщины обводок и параметры фокуса в основной теме.
class AppBorderMetrics extends ThemeExtension<AppBorderMetrics> {
  /// Создаёт набор с явно переданными параметрами для установки в теме.
  const AppBorderMetrics({
    required this.hairline,
    required this.emphasis,
    required this.highContrastFocus,
    required this.focusOffset,
  });

  /// Минимальная толщина обычной обводки.
  final double hairline;

  /// Толщина обводки для визуально выделенного элемента.
  final double emphasis;

  /// Толщина фокусного кольца в режиме повышенной контрастности.
  final double highContrastFocus;

  /// Смещение для фокуса.
  final double focusOffset;
  @override
  AppBorderMetrics copyWith({
    double? hairline,
    double? emphasis,
    double? highContrastFocus,
    double? focusOffset,
  }) => AppBorderMetrics(
    hairline: hairline ?? this.hairline,
    emphasis: emphasis ?? this.emphasis,
    highContrastFocus: highContrastFocus ?? this.highContrastFocus,
    focusOffset: focusOffset ?? this.focusOffset,
  );
  @override
  AppBorderMetrics lerp(
    covariant AppBorderMetrics? other,
    double interpolationAmount,
  ) {
    if (other == null) return this;
    return AppBorderMetrics(
      hairline: lerpDouble(hairline, other.hairline, interpolationAmount)!,
      emphasis: lerpDouble(emphasis, other.emphasis, interpolationAmount)!,
      highContrastFocus: lerpDouble(
        highContrastFocus,
        other.highContrastFocus,
        interpolationAmount,
      )!,
      focusOffset: lerpDouble(
        focusOffset,
        other.focusOffset,
        interpolationAmount,
      )!,
    );
  }
}
