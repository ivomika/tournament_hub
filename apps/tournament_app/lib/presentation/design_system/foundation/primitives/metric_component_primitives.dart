import 'package:flutter/material.dart';

/// Базовые значения геометрии компонента показателя, из которых собираются токены темы.
abstract final class MetricComponentPrimitives {
  /// Размер блока достижений в широкой раскладке для компоновки и отображения.
  static const desktopAchievementSize = 88.0;

  /// Множитель высоты строки для блока достижений.
  static const achievementLine = .95;

  /// Высота показателя достижения в логических пикселях.
  static const achievementMinHeight = 180.0;

  /// Высота простого показателя без акцента в логических пикселях.
  static const plainMinHeight = 160.0;

  /// Расчётное число символов, используемое при измерении подписи.
  static const labelCharacters = 13.0;

  /// Доля непрозрачности для иконки.
  static const iconOpacity = .65;

  /// Центрирует строку внутри доступной ширины.
  static const centerText = TextAlign.center;
}
