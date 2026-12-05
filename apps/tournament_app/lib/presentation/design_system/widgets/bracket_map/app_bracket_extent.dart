import 'package:flutter/material.dart';

/// Двумерный размер полотна карты сетки.
@immutable
class AppBracketExtent {
  /// Принимает ширину и высоту полотна в логических пикселях.
  const AppBracketExtent(this.width, this.height);

  /// Горизонтальный размер полотна, в логических пикселях.
  final double width;

  /// Вертикальный размер полотна, в логических пикселях.
  final double height;

  /// Возвращает размеры полотна в формате Flutter для расчёта занимаемой области.
  Size get size => Size(width, height);
}
