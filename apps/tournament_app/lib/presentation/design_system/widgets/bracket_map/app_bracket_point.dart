import 'package:flutter/material.dart';

/// Геометрия диаграммы — подготовленные данные, не оформление виджета.
@immutable
class AppBracketPoint {
  /// Принимает смещение от начала полотна по двум осям.
  const AppBracketPoint(this.dx, this.dy);

  /// Горизонтальная координата от начала полотна.
  final double dx;

  /// Вертикальная координата от начала полотна.
  final double dy;
}
