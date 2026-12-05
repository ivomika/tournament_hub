import 'package:flutter/material.dart';

/// Размеры демонстрационных образцов в каталоге фундаментальных токенов.
class FoundationSampleMetrics extends ThemeExtension<FoundationSampleMetrics> {
  /// Создаёт набор с явно переданными параметрами для установки в теме.
  const FoundationSampleMetrics({
    required this.barHeight,
    required this.barRadius,
    required this.shapeExtent,
    required this.fontSize,
    required this.center,
  });

  /// Высота полосы в логических пикселях.
  final double barHeight, shapeExtent, fontSize;

  /// Радиус скругления для полосы.
  final BorderRadius barRadius;

  /// Размещение по центру доступной области.
  final Alignment center;
  @override
  FoundationSampleMetrics copyWith({
    double? barHeight,
    BorderRadius? barRadius,
    double? shapeExtent,
    double? fontSize,
    Alignment? center,
  }) => FoundationSampleMetrics(
    barHeight: barHeight ?? this.barHeight,
    barRadius: barRadius ?? this.barRadius,
    shapeExtent: shapeExtent ?? this.shapeExtent,
    fontSize: fontSize ?? this.fontSize,
    center: center ?? this.center,
  );
  @override
  FoundationSampleMetrics lerp(
    covariant FoundationSampleMetrics? other,
    double interpolationAmount,
  ) => other == null
      ? this
      : FoundationSampleMetrics(
          barHeight:
              barHeight + (other.barHeight - barHeight) * interpolationAmount,
          barRadius: BorderRadius.lerp(
            barRadius,
            other.barRadius,
            interpolationAmount,
          )!,
          shapeExtent:
              shapeExtent +
              (other.shapeExtent - shapeExtent) * interpolationAmount,
          fontSize:
              fontSize + (other.fontSize - fontSize) * interpolationAmount,
          center: Alignment.lerp(center, other.center, interpolationAmount)!,
        );
}
