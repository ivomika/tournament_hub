import 'package:flutter/material.dart';

/// Типографические параметры индикаторов статуса.
class AppStatusMetrics extends ThemeExtension<AppStatusMetrics> {
  /// Создаёт набор с явно переданными параметрами для установки в теме.
  const AppStatusMetrics({required this.inlineHeightBehavior});

  /// Правило применения высоты строки для текста в составе элемента управления.
  final TextHeightBehavior inlineHeightBehavior;
  @override
  AppStatusMetrics copyWith({TextHeightBehavior? inlineHeightBehavior}) =>
      AppStatusMetrics(
        inlineHeightBehavior: inlineHeightBehavior ?? this.inlineHeightBehavior,
      );
  @override
  AppStatusMetrics lerp(
    covariant AppStatusMetrics? other,
    double interpolationAmount,
  ) {
    if (other == null) return this;
    return AppStatusMetrics(
      inlineHeightBehavior: interpolationAmount < .5
          ? inlineHeightBehavior
          : other.inlineHeightBehavior,
    );
  }
}
