import 'package:flutter/foundation.dart';

/// Фазы сценария, по которым экран выбирает данные и доступные действия.
enum UtilityPhase {
  /// Операция ожидает получения данных или готовности зависимости.
  loading,

  /// Операция завершилась ошибкой и выводит сообщение.
  error,
}

/// Данные для общего экрана ожидания или сбоя операции.
@immutable
sealed class UtilityScreenState {
  /// Создаёт неизменяемый снимок данных экрана ожидания или ошибки.
  const factory UtilityScreenState({
    required UtilityPhase phase,
    String? title,
    String? heading,
    String? accent,
    String? note,
    String? progressLabel,
  }) = _UtilityScreenState;

  const UtilityScreenState._({
    required this.phase,
    this.title,
    this.heading,
    this.accent,
    this.note,
    this.progressLabel,
  });

  /// Определяет, показывается ли ожидание операции или сообщение о сбое.
  final UtilityPhase phase;

  /// Заголовок, переданный вызывающей стороной для текущего представления.
  final String? title;

  /// Основная строка сообщения об ожидании. При null используется локализованная подсказка экрана.
  final String? heading;

  /// Выделенная строка сообщения. Пустая строка скрывает её, а null включает локализованный текст.
  final String? accent;

  /// Дополнительная поясняющая строка рядом с основными данными.
  final String? note;

  /// Подпись под ходом операции. При null отдельная строка не показывается.
  final String? progressLabel;
}

final class _UtilityScreenState extends UtilityScreenState {
  const _UtilityScreenState({
    required super.phase,
    super.title,
    super.heading,
    super.accent,
    super.note,
    super.progressLabel,
  }) : super._();
}
