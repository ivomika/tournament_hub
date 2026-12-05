import 'package:flutter/material.dart';

/// Базовые значения геометрии списка выбора, из которых собираются токены темы.
abstract final class SelectPrimitives {
  /// Поворот стрелки в долях полного оборота.
  static const chevronTurns = 1;

  /// Ширина верхней границы нижней панели в логических пикселях.
  static const sheetMaxWidth = 480.0;

  /// Размер области закрытия в логических пикселях.
  static const closeExtent = 44.0;

  /// Ширина ручки в логических пикселях.
  static const handleWidth = 40.0;

  /// Высота ручки в логических пикселях.
  static const handleHeight = 4.0;

  /// Внутренний отступ у нижней кромки панели выбора.
  static const sheetBottom = 28.0;

  /// Размер заголовка нижней панели для компоновки и отображения.
  static const sheetTitleSize = 22.0;

  /// Множитель высоты строки для заголовка нижней панели.
  static const sheetTitleLine = 1.3;

  /// Множитель высоты строки для широкого режима.
  static const desktopLine = 1.4;

  /// Вес шрифта для варианта выбора.
  static const optionWeight = FontWeight.w500;

  /// Вес шрифта для выбранного варианта.
  static const selectedWeight = FontWeight.w700;
}
