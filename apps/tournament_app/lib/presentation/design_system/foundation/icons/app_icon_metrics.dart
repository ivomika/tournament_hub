import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

/// Размеры иконок для стандартных и увеличенных действий.
class AppIconMetrics extends ThemeExtension<AppIconMetrics> {
  /// Создаёт набор с явно переданными параметрами для установки в теме.
  const AppIconMetrics({
    required this.small,
    required this.medium,
    required this.standard,
    required this.large,
    required this.display,
    required this.hero,
  });

  /// Размер для плотного интерфейса.
  final double small;

  /// Размер для элемента со средним визуальным весом.
  final double medium;

  /// Размер для обычного элемента управления.
  final double standard;

  /// Размер для крупного действия.
  final double large;

  /// Размер для иконки с максимальным визуальным приоритетом.
  final double display;

  /// Размер для иконки в центре главного блока.
  final double hero;
  @override
  AppIconMetrics copyWith({
    double? small,
    double? medium,
    double? standard,
    double? large,
    double? display,
    double? hero,
  }) => AppIconMetrics(
    small: small ?? this.small,
    medium: medium ?? this.medium,
    standard: standard ?? this.standard,
    large: large ?? this.large,
    display: display ?? this.display,
    hero: hero ?? this.hero,
  );
  @override
  AppIconMetrics lerp(
    covariant AppIconMetrics? other,
    double interpolationAmount,
  ) {
    if (other == null) return this;
    return AppIconMetrics(
      small: lerpDouble(small, other.small, interpolationAmount)!,
      medium: lerpDouble(medium, other.medium, interpolationAmount)!,
      standard: lerpDouble(standard, other.standard, interpolationAmount)!,
      large: lerpDouble(large, other.large, interpolationAmount)!,
      display: lerpDouble(display, other.display, interpolationAmount)!,
      hero: lerpDouble(hero, other.hero, interpolationAmount)!,
    );
  }
}
