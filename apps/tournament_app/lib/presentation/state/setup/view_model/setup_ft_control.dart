import 'package:flutter/foundation.dart';

/// Подписи и действия выбора числа побед в схватке.
@immutable
class SetupFtControl {
  /// Создаёт вариант настройки турнира с заданными значениями.
  const SetupFtControl({
    required this.label,
    required this.valueLabel,
    required this.onDecrease,
    required this.onIncrease,
  });

  /// Название этапа, к которому относится указанное число побед.
  final String label;

  /// Локализованное обозначение выбранного числа побед.
  final String valueLabel;

  /// Запрашивает уменьшение числа побед. При null шаг недоступен.
  final VoidCallback? onDecrease;

  /// Запрашивает увеличение числа побед. При null шаг недоступен.
  final VoidCallback? onIncrease;
}
