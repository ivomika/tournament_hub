import 'package:flutter/material.dart';

/// Базовые значения геометрии полей ввода, из которых собираются токены темы.
abstract final class FieldPrimitives {
  /// Высота сообщения в мобильной раскладке в логических пикселях.
  static const mobileMessageHeight = 192.0;

  /// Высота сообщения в широкой раскладке в логических пикселях.
  static const desktopMessageHeight = 220.0;

  /// Множитель высоты строки для однострочного поля.
  static const singleLine = 1;

  /// Привязка к середине левого края области.
  static const centerLeft = Alignment.centerLeft;

  /// Растягивает дочерние элементы на доступную ширину поперечной оси.
  static const stretch = CrossAxisAlignment.stretch;

  /// Выравнивает содержимое к началу поперечной оси.
  static const start = CrossAxisAlignment.start;
}
