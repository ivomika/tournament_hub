import 'package:flutter/material.dart';

/// Размеры и пропорции отображения счёта матча.
class AppScoreMetrics extends ThemeExtension<AppScoreMetrics> {
  /// Создаёт набор с явно переданными параметрами для установки в теме.
  const AppScoreMetrics({required this.desktopSize, required this.lineHeight});

  /// Размер широкого режима для компоновки и отображения.
  final double desktopSize, lineHeight;
  @override
  AppScoreMetrics copyWith({double? desktopSize, double? lineHeight}) =>
      AppScoreMetrics(
        desktopSize: desktopSize ?? this.desktopSize,
        lineHeight: lineHeight ?? this.lineHeight,
      );
  @override
  AppScoreMetrics lerp(
    covariant AppScoreMetrics? other,
    double interpolationAmount,
  ) {
    if (other == null) return this;
    return AppScoreMetrics(
      desktopSize:
          desktopSize + (other.desktopSize - desktopSize) * interpolationAmount,
      lineHeight:
          lineHeight + (other.lineHeight - lineHeight) * interpolationAmount,
    );
  }
}
