import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

/// Шкала расстояний для компоновки компонентов и экранов.
class AppSpacing extends ThemeExtension<AppSpacing> {
  /// Создаёт набор с явно переданными параметрами для установки в теме.
  const AppSpacing({
    required this.space0,
    required this.space4,
    required this.space8,
    required this.space12,
    required this.space16,
    required this.space20,
    required this.space24,
    required this.space32,
    required this.space48,
    required this.space64,
  });

  /// Шаг шкалы отступов в 0 логических пикселей.
  final double space0;

  /// Шаг шкалы отступов в 4 логических пикселей.
  final double space4;

  /// Шаг шкалы отступов в 8 логических пикселей.
  final double space8;

  /// Шаг шкалы отступов в 12 логических пикселей.
  final double space12;

  /// Шаг шкалы отступов в 16 логических пикселей.
  final double space16;

  /// Шаг шкалы отступов в 20 логических пикселей.
  final double space20;

  /// Шаг шкалы отступов в 24 логических пикселей.
  final double space24;

  /// Шаг шкалы отступов в 32 логических пикселей.
  final double space32;

  /// Шаг шкалы отступов в 48 логических пикселей.
  final double space48;

  /// Шаг шкалы отступов в 64 логических пикселей.
  final double space64;
  @override
  AppSpacing copyWith({
    double? space0,
    double? space4,
    double? space8,
    double? space12,
    double? space16,
    double? space20,
    double? space24,
    double? space32,
    double? space48,
    double? space64,
  }) => AppSpacing(
    space0: space0 ?? this.space0,
    space4: space4 ?? this.space4,
    space8: space8 ?? this.space8,
    space12: space12 ?? this.space12,
    space16: space16 ?? this.space16,
    space20: space20 ?? this.space20,
    space24: space24 ?? this.space24,
    space32: space32 ?? this.space32,
    space48: space48 ?? this.space48,
    space64: space64 ?? this.space64,
  );
  @override
  AppSpacing lerp(covariant AppSpacing? other, double interpolationAmount) {
    if (other == null) return this;
    return AppSpacing(
      space0: lerpDouble(space0, other.space0, interpolationAmount)!,
      space4: lerpDouble(space4, other.space4, interpolationAmount)!,
      space8: lerpDouble(space8, other.space8, interpolationAmount)!,
      space12: lerpDouble(space12, other.space12, interpolationAmount)!,
      space16: lerpDouble(space16, other.space16, interpolationAmount)!,
      space20: lerpDouble(space20, other.space20, interpolationAmount)!,
      space24: lerpDouble(space24, other.space24, interpolationAmount)!,
      space32: lerpDouble(space32, other.space32, interpolationAmount)!,
      space48: lerpDouble(space48, other.space48, interpolationAmount)!,
      space64: lerpDouble(space64, other.space64, interpolationAmount)!,
    );
  }
}
