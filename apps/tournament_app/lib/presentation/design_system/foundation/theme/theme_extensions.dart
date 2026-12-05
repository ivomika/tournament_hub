import 'package:flutter/material.dart';

/// Достаёт обязательное расширение из собранной темы приложения.
abstract final class ThemeExtensions {
  /// Возвращает расширение типа T или бросает StateError, если основная тема собрана без него.
  static T require<T>(ThemeData theme) {
    final value = theme.extension<T>();
    if (value == null) {
      throw StateError('Основная ThemeData не содержит extension $T');
    }
    return value;
  }
}
