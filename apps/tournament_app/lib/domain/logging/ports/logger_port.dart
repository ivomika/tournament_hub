import 'package:tournament_app/domain/logging/models/log_event.dart';
import 'package:tournament_app/domain/logging/models/log_level.dart';
import 'package:tournament_app/domain/logging/models/log_submission_result.dart';

/// Принимает типизированные события одной области диагностики.
abstract interface class LoggerPort<Event extends LogEvent> {
  /// Передаёт запись настроенному получателю. Текст и ошибка должны быть безопасны для вывода.
  /// Сбой приёма возвращается значением `LogRejected`, чтобы сценарий мог продолжиться.
  /// `LogAccepted` подтверждает приём. Дальнейшая доставка зависит от адаптера.
  LogSubmissionResult log(
    Event event, {
    LogLevel level = LogLevel.info,
    String? message,
    Object? error,
    StackTrace? stackTrace,
  });
}
