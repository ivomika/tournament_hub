import 'package:flutter/material.dart';

/// Цвет и геометрия кольца фокуса, переданные темой компонента.
class AppFocusRingTheme {
  /// Создаёт элемент с переданными настройками отображения.
  const AppFocusRingTheme({
    required this.color,
    required this.width,
    required this.offset,
    required this.radius,
    required this.capsule,
    required this.half,
  }) : assert(capsule || radius != null);

  /// Цвет текущего образца или рисуемого элемента.
  final Color color;

  /// Ширина области, в пределах которой рисуется элемент.
  final double width;

  /// Смещение контура относительно исходной границы компонента.
  final double offset;

  /// Не нужен для капсулы: её углы определяются фактическим размером.
  final BorderRadius? radius;

  /// Форма контура с полностью скруглёнными концами.
  final bool capsule;

  /// Доля размера, соответствующая половине доступной области.
  final double half;
}
