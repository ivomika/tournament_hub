import 'package:flutter/material.dart';

/// Геометрия поля ввода, текста и вспомогательных элементов.
class AppFieldMetrics extends ThemeExtension<AppFieldMetrics> {
  /// Создаёт набор с явно переданными параметрами для установки в теме.
  const AppFieldMetrics({
    required this.mobileMessageHeight,
    required this.desktopMessageHeight,
    required this.singleLine,
    required this.centerLeft,
    required this.stretch,
    required this.start,
  });

  /// Высота сообщения в мобильной раскладке в логических пикселях.
  final double mobileMessageHeight, desktopMessageHeight;

  /// Множитель высоты строки для однострочного поля.
  final int singleLine;

  /// Привязка к середине левого края области.
  final Alignment centerLeft;

  /// Растягивает дочерние элементы на доступную ширину поперечной оси.
  final CrossAxisAlignment stretch, start;
  @override
  AppFieldMetrics copyWith({
    double? mobileMessageHeight,
    double? desktopMessageHeight,
    int? singleLine,
    Alignment? centerLeft,
    CrossAxisAlignment? stretch,
    CrossAxisAlignment? start,
  }) => AppFieldMetrics(
    mobileMessageHeight: mobileMessageHeight ?? this.mobileMessageHeight,
    desktopMessageHeight: desktopMessageHeight ?? this.desktopMessageHeight,
    singleLine: singleLine ?? this.singleLine,
    centerLeft: centerLeft ?? this.centerLeft,
    stretch: stretch ?? this.stretch,
    start: start ?? this.start,
  );
  @override
  AppFieldMetrics lerp(
    covariant AppFieldMetrics? other,
    double interpolationAmount,
  ) {
    if (other == null) return this;
    return AppFieldMetrics(
      mobileMessageHeight:
          mobileMessageHeight +
          (other.mobileMessageHeight - mobileMessageHeight) *
              interpolationAmount,
      desktopMessageHeight:
          desktopMessageHeight +
          (other.desktopMessageHeight - desktopMessageHeight) *
              interpolationAmount,
      singleLine: interpolationAmount < .5 ? singleLine : other.singleLine,
      centerLeft: Alignment.lerp(
        centerLeft,
        other.centerLeft,
        interpolationAmount,
      )!,
      stretch: interpolationAmount < .5 ? stretch : other.stretch,
      start: interpolationAmount < .5 ? start : other.start,
    );
  }
}
