import 'package:flutter/material.dart';

/// Базовые значения геометрии элементов управления, из которых собираются токены темы.
abstract final class ControlPrimitives {
  /// Доля размера, соответствующая половине доступной области.
  static const half = 0.5;

  /// Вес шрифта для обычного варианта.
  static const regularWeight = FontWeight.w400;

  /// Настройки осей вариативного шрифта для обычного начертания.
  static const regularVariations = [FontVariation('wght', 400)];

  /// Множитель высоты строки для обычного варианта.
  static const regularLine = 1.5;

  /// Распределяет свободное место между элементами без крайних отступов.
  static const spaceBetween = MainAxisAlignment.spaceBetween;

  /// Размещение по центру доступной области.
  static const center = MainAxisAlignment.center;

  /// Центрирует дочерние элементы по поперечной оси.
  static const centerCross = CrossAxisAlignment.center;

  /// Привязка к верхнему левому углу области.
  static const topLeft = Alignment.topLeft;

  /// Нулевая геометрия для варианта без зазора или смещения.
  static const zero = 0.0;

  /// Полностью прозрачный цвет для слоя без заливки.
  static const transparent = Colors.transparent;

  /// Ширина удаления в логических пикселях.
  static const removeWidth = 88.0;

  /// Высота удаления в логических пикселях.
  static const removeHeight = 72.0;

  /// Размер области иконки удаления в логических пикселях.
  static const removeIconExtent = 40.0;
}
