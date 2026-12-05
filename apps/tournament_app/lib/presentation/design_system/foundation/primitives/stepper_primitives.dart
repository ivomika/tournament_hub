import 'package:flutter/material.dart';

/// Базовые значения геометрии степпера, из которых собираются токены темы.
abstract final class StepperPrimitives {
  /// Ширина вертикальной группы подписей в логических пикселях.
  static const labelStackWidth = 330.0;

  /// Непрозрачность степпера, когда изменение значения недоступно.
  static const disabledOpacity = 0.4;

  /// Выравнивание для содержимого значения.
  static const valueAlignment = TextAlign.center;

  /// Размещение по центру доступной области.
  static const center = Alignment.center;

  /// Настройки глифов цифр для стабильной ширины числовых колонок.
  static const numericFeatures = [FontFeature.tabularFigures()];
}
