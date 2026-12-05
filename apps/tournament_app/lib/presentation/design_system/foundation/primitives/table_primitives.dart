import 'package:flutter/material.dart';

/// Базовые значения геометрии таблицы, из которых собираются токены темы.
abstract final class TablePrimitives {
  /// Отступ или выравнивание у замыкающего края строки таблицы.
  static const trailing = TextAlign.right;

  /// Выравнивание для содержимого вертикальной оси.
  static const verticalAlignment = TableCellVerticalAlignment.middle;
}
