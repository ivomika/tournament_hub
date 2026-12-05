import 'package:flutter/material.dart';

/// Геометрия трека и волны индикатора прогресса.
class AppProgressMetrics extends ThemeExtension<AppProgressMetrics> {
  /// Создаёт набор с явно переданными параметрами для установки в теме.
  const AppProgressMetrics({
    required this.height,
    required this.width,
    required this.strokeWidth,
    required this.trackStrokeWidth,
    required this.wavelength,
    required this.waveSpeed,
    required this.staticValue,
  });

  /// Высота области отрисовки.
  final double height;

  /// Ширина области, в пределах которой рисуется элемент.
  final double width;

  /// Ширина линии в логических пикселях.
  final double strokeWidth;

  /// Ширина штриха дорожки индикатора в логических пикселях.
  final double trackStrokeWidth;

  /// Длина периода волны в логических пикселях.
  final double wavelength;

  /// Скорость перемещения фазы волны.
  final double waveSpeed;

  /// Опорное положение индикатора в статическом состоянии.
  final double staticValue;
  @override
  AppProgressMetrics copyWith({
    double? height,
    double? width,
    double? strokeWidth,
    double? trackStrokeWidth,
    double? wavelength,
    double? waveSpeed,
    double? staticValue,
  }) => AppProgressMetrics(
    height: height ?? this.height,
    width: width ?? this.width,
    strokeWidth: strokeWidth ?? this.strokeWidth,
    trackStrokeWidth: trackStrokeWidth ?? this.trackStrokeWidth,
    wavelength: wavelength ?? this.wavelength,
    waveSpeed: waveSpeed ?? this.waveSpeed,
    staticValue: staticValue ?? this.staticValue,
  );
  @override
  AppProgressMetrics lerp(
    covariant AppProgressMetrics? other,
    double interpolationAmount,
  ) {
    if (other == null) return this;
    return AppProgressMetrics(
      height: height + (other.height - height) * interpolationAmount,
      width: width + (other.width - width) * interpolationAmount,
      strokeWidth:
          strokeWidth + (other.strokeWidth - strokeWidth) * interpolationAmount,
      trackStrokeWidth:
          trackStrokeWidth +
          (other.trackStrokeWidth - trackStrokeWidth) * interpolationAmount,
      wavelength:
          wavelength + (other.wavelength - wavelength) * interpolationAmount,
      waveSpeed:
          waveSpeed + (other.waveSpeed - waveSpeed) * interpolationAmount,
      staticValue:
          staticValue + (other.staticValue - staticValue) * interpolationAmount,
    );
  }
}
