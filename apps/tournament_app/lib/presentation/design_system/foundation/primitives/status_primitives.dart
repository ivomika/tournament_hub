import 'package:flutter/material.dart';

/// Базовые значения геометрии индикаторов статуса, из которых собираются токены темы.
abstract final class StatusPrimitives {
  /// Правило применения высоты строки для текста в составе элемента управления.
  static const inlineHeightBehavior = TextHeightBehavior(
    applyHeightToFirstAscent: false,
    applyHeightToLastDescent: false,
  );
}
