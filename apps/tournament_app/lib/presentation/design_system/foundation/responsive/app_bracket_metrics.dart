import 'package:flutter/material.dart';

/// Геометрия и пределы масштабирования турнирной сетки.
class AppBracketMetrics extends ThemeExtension<AppBracketMetrics> {
  /// Создаёт набор с явно переданными параметрами для установки в теме.
  const AppBracketMetrics({
    required this.width,
    required this.minHeight,
    required this.labelSize,
    required this.smallSize,
    required this.unknownSize,
  });

  /// Ширина области, в пределах которой рисуется элемент.
  final double width;

  /// Высота нижней границы в логических пикселях.
  final double minHeight;

  /// Размер подписи для компоновки и отображения.
  final double labelSize;

  /// Размер малого варианта для компоновки и отображения.
  final double smallSize;

  /// Размер запасного варианта для компоновки и отображения.
  final double unknownSize;
  @override
  AppBracketMetrics copyWith({
    double? width,
    double? minHeight,
    double? labelSize,
    double? smallSize,
    double? unknownSize,
  }) => AppBracketMetrics(
    width: width ?? this.width,
    minHeight: minHeight ?? this.minHeight,
    labelSize: labelSize ?? this.labelSize,
    smallSize: smallSize ?? this.smallSize,
    unknownSize: unknownSize ?? this.unknownSize,
  );
  @override
  AppBracketMetrics lerp(
    covariant AppBracketMetrics? other,
    double interpolationAmount,
  ) {
    if (other == null) return this;
    return AppBracketMetrics(
      width: width + (other.width - width) * interpolationAmount,
      minHeight:
          minHeight + (other.minHeight - minHeight) * interpolationAmount,
      labelSize:
          labelSize + (other.labelSize - labelSize) * interpolationAmount,
      smallSize:
          smallSize + (other.smallSize - smallSize) * interpolationAmount,
      unknownSize:
          unknownSize + (other.unknownSize - unknownSize) * interpolationAmount,
    );
  }
}
