import 'package:flutter/material.dart';

/// Связывает стили основного интерфейса с их назначением.
class AppTypeRoles extends ThemeExtension<AppTypeRoles> {
  /// Создаёт набор с явно переданными параметрами для установки в теме.
  const AppTypeRoles({
    required this.interfaceStyle,
    required this.normalTracking,
    required this.score,
  });

  /// Базовый стиль текста интерфейса, от которого наследуются роли.
  final TextStyle Function(TextStyle) interfaceStyle;

  /// Оформление числового счёта матча.
  final TextStyle score;

  /// Межбуквенный интервал для обычного режима.
  final double normalTracking;
  @override
  AppTypeRoles copyWith({
    TextStyle Function(TextStyle)? interfaceStyle,
    double? normalTracking,
    TextStyle? score,
  }) => AppTypeRoles(
    interfaceStyle: interfaceStyle ?? this.interfaceStyle,
    normalTracking: normalTracking ?? this.normalTracking,
    score: score ?? this.score,
  );
  @override
  AppTypeRoles lerp(covariant AppTypeRoles? other, double interpolationAmount) {
    if (other == null) return this;
    return AppTypeRoles(
      interfaceStyle: interpolationAmount < 0.5
          ? interfaceStyle
          : other.interfaceStyle,
      normalTracking:
          normalTracking +
          (other.normalTracking - normalTracking) * interpolationAmount,
      score: TextStyle.lerp(score, other.score, interpolationAmount)!,
    );
  }
}
