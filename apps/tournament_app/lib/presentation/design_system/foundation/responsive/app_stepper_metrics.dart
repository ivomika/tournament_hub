import 'package:flutter/material.dart';

/// Размеры области значения и кнопок числового степпера.
class AppStepperMetrics extends ThemeExtension<AppStepperMetrics> {
  /// Создаёт набор с явно переданными параметрами для установки в теме.
  const AppStepperMetrics({
    required this.labelStackWidth,
    required this.disabledOpacity,
    required this.valueAlignment,
    required this.center,
    required this.numericFeatures,
  });

  /// Ширина вертикальной группы подписей в логических пикселях.
  final double labelStackWidth;

  /// Непрозрачность степпера, когда изменение значения недоступно.
  final double disabledOpacity;

  /// Выравнивание для содержимого значения.
  final TextAlign valueAlignment;

  /// Размещение по центру доступной области.
  final Alignment center;

  /// Настройки глифов цифр для стабильной ширины числовых колонок.
  final List<FontFeature> numericFeatures;
  @override
  AppStepperMetrics copyWith({
    double? labelStackWidth,
    double? disabledOpacity,
    TextAlign? valueAlignment,
    Alignment? center,
    List<FontFeature>? numericFeatures,
  }) => AppStepperMetrics(
    labelStackWidth: labelStackWidth ?? this.labelStackWidth,
    disabledOpacity: disabledOpacity ?? this.disabledOpacity,
    valueAlignment: valueAlignment ?? this.valueAlignment,
    center: center ?? this.center,
    numericFeatures: numericFeatures ?? this.numericFeatures,
  );
  @override
  AppStepperMetrics lerp(
    covariant AppStepperMetrics? other,
    double interpolationAmount,
  ) {
    if (other == null) return this;
    return AppStepperMetrics(
      labelStackWidth:
          labelStackWidth +
          (other.labelStackWidth - labelStackWidth) * interpolationAmount,
      disabledOpacity:
          disabledOpacity +
          (other.disabledOpacity - disabledOpacity) * interpolationAmount,
      valueAlignment: interpolationAmount < .5
          ? valueAlignment
          : other.valueAlignment,
      center: interpolationAmount < .5 ? center : other.center,
      numericFeatures: interpolationAmount < .5
          ? numericFeatures
          : other.numericFeatures,
    );
  }
}
