import 'package:flutter/material.dart';

/// Числовые параметры гарнитур, интервалов и размеров текста.
class AppTextMetrics extends ThemeExtension<AppTextMetrics> {
  /// Создаёт набор с явно переданными параметрами для установки в теме.
  const AppTextMetrics({
    required this.compactHeaderLine,
    required this.comfortableHeaderLine,
  });

  /// Множитель высоты строки для заголовка в плотной раскладке.
  final double compactHeaderLine, comfortableHeaderLine;
  @override
  AppTextMetrics copyWith({
    double? compactHeaderLine,
    double? comfortableHeaderLine,
  }) => AppTextMetrics(
    compactHeaderLine: compactHeaderLine ?? this.compactHeaderLine,
    comfortableHeaderLine: comfortableHeaderLine ?? this.comfortableHeaderLine,
  );
  @override
  AppTextMetrics lerp(
    covariant AppTextMetrics? other,
    double interpolationAmount,
  ) {
    if (other == null) return this;
    return AppTextMetrics(
      compactHeaderLine:
          compactHeaderLine +
          (other.compactHeaderLine - compactHeaderLine) * interpolationAmount,
      comfortableHeaderLine:
          comfortableHeaderLine +
          (other.comfortableHeaderLine - comfortableHeaderLine) *
              interpolationAmount,
    );
  }
}
