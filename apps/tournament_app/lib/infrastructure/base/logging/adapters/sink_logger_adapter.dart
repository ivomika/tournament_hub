import 'package:tournament_app/domain/domain.dart';
import 'package:tournament_app/infrastructure/base/logging/contract/log_sink.dart';

/// Формирует запись и направляет её получателю, выбранному для этой области.
final class SinkLoggerAdapter<Event extends LogEvent>
    implements LoggerPort<Event> {
  /// Принимает получателя и источник времени для формирования записей.
  /// Если часы не переданы, использует текущее системное время.
  SinkLoggerAdapter({required this.sink, DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  /// Получатель записей этой области. Выбирается при сборке приложения.
  final LogSink sink;
  final DateTime Function() _clock;

  @override
  LogSubmissionResult log(
    Event event, {
    LogLevel level = LogLevel.info,
    String? message,
    Object? error,
    StackTrace? stackTrace,
  }) {
    try {
      sink.write(
        LogRecord(
          event: event,
          timestamp: _clock(),
          level: level,
          message: message,
          error: error,
          stackTrace: stackTrace,
        ),
      );
      return const LogAccepted();
    } catch (outputError, outputStackTrace) {
      // Повторное логирование здесь создало бы рекурсию того же сбоя.
      return LogRejected(outputError, outputStackTrace);
    }
  }
}
