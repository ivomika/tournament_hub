import 'package:flutter/material.dart';

/// Геометрия строк списка участников и жеста удаления.
class AppRosterMetrics extends ThemeExtension<AppRosterMetrics> {
  /// Создаёт набор с явно переданными параметрами для установки в теме.
  const AppRosterMetrics({
    required this.cardHeight,
    required this.swipeThreshold,
  });

  /// Высота карточки в логических пикселях.
  final double cardHeight, swipeThreshold;
  @override
  AppRosterMetrics copyWith({double? cardHeight, double? swipeThreshold}) =>
      AppRosterMetrics(
        cardHeight: cardHeight ?? this.cardHeight,
        swipeThreshold: swipeThreshold ?? this.swipeThreshold,
      );
  @override
  AppRosterMetrics lerp(
    covariant AppRosterMetrics? other,
    double interpolationAmount,
  ) {
    if (other == null) return this;
    return AppRosterMetrics(
      cardHeight:
          cardHeight + (other.cardHeight - cardHeight) * interpolationAmount,
      swipeThreshold:
          swipeThreshold +
          (other.swipeThreshold - swipeThreshold) * interpolationAmount,
    );
  }
}
