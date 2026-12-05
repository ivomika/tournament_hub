import 'package:flutter/material.dart';

/// Общий контракт значений ячейки при формировании строки таблицы.
sealed class AppTableCell {
  /// Общий конструктор для поддерживаемых видов значения.
  const AppTableCell();
}

/// Использует простой текст в ячейке с выравниванием её столбца.
class AppTableTextCell extends AppTableCell {
  /// Принимает текст, подготовленный для показа в текущей локали.
  const AppTableTextCell(this.text);

  /// Текст, который выводится пользователю.
  final String text;
}

/// Показывает аватар и текстовые данные участника в отдельной ячейке.
class AppTableIdentityCell extends AppTableCell {
  /// Принимает подписи, инициалы и необязательный цвет аватара.
  const AppTableIdentityCell({
    required this.primary,
    required this.secondary,
    required this.initials,
    this.avatarForeground,
  });

  /// Основное отображаемое имя или значение.
  final String primary;

  /// Дополнительная подпись под основным именем.
  final String secondary;

  /// Инициалы для текстового аватара.
  final String initials;

  /// Цвет инициалов. При null используется цвет темы аватара.
  final Color? avatarForeground;
}
