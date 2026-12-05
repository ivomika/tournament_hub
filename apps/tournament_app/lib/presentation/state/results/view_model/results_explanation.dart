import 'package:flutter/foundation.dart';

/// Раскрываемое пояснение итогового распределения мест.
@immutable
class ResultsExplanation {
  /// Создаёт вариант экрана итоговых мест турнира с заданными значениями.
  const ResultsExplanation({
    required this.title,
    required this.text,
    required this.expanded,
    required this.onToggle,
  });

  /// Заголовок, переданный вызывающей стороной для текущего представления.
  final String title;

  /// Текст для вывода в данном элементе.
  final String text;

  /// Указывает, видимо ли дополнительное содержимое секции.
  final bool expanded;

  /// Запрашивает изменение раскрытого состояния.
  final VoidCallback? onToggle;
}
