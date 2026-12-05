import 'package:tournament_app/domain/logging/models/log_event.dart';
import 'package:tournament_app/domain/logging/models/log_scope.dart';

/// Типизированные события жизненного цикла сетевого запроса.
enum NetworkLogEvent implements LogEvent {
  /// Запущена отправка запроса.
  requestStarted,

  /// Получен подтверждённый результат запроса.
  requestCompleted,

  /// Сетевой запрос завершился сбоем.
  requestFailed;

  @override
  LogScope get scope => LogScope.network;
}
