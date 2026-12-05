import 'package:tournament_app/domain/logging/models/log_event.dart';
import 'package:tournament_app/domain/logging/models/log_level.dart';
import 'package:tournament_app/domain/logging/models/log_scope.dart';

/// Неизменяемая диагностическая запись, передаваемая получателю логов.
final class LogRecord {
  /// Создаёт запись одного события. Сообщение и ошибка должны быть безопасны для вывода.
  const LogRecord({
    required this.event,
    required this.timestamp,
    this.level = LogLevel.info,
    this.message,
    this.error,
    this.stackTrace,
  });

  /// Событие определяет действие и его область.
  final LogEvent event;

  /// Фактическое время формирования записи. Может быть задано в UTC или по местному времени.
  final DateTime timestamp;

  /// Важность записи, независимо от её области.
  final LogLevel level;

  /// Дополнительный безопасный контекст, либо null при его отсутствии.
  final String? message;

  /// Связанная ошибка для диагностики либо null для штатного события.
  final Object? error;

  /// Исходный стек связанной ошибки, если он доступен и безопасен для вывода.
  final StackTrace? stackTrace;

  /// Область наследуется от события, поэтому не может с ним расходиться.
  LogScope get scope => event.scope;
}
