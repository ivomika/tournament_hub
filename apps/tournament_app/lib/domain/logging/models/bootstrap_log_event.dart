import 'package:tournament_app/domain/logging/models/log_event.dart';
import 'package:tournament_app/domain/logging/models/log_scope.dart';

/// События обязательных шагов и готовности приложения при запуске.
enum BootstrapLogEvent implements LogEvent {
  /// Запущено действие очередного шага.
  stepStarted,

  /// Текущий шаг подтвердил успешное завершение.
  stepSucceeded,

  /// Текущий шаг завершился сбоем, останавливающим запуск.
  stepFailed,

  /// Запрошена повторная попытка выполнения после сбоя.
  retrying,

  /// Работа по запуску отменена.
  cancelled,

  /// Завершены шаги, необходимые для готовности приложения.
  ready;

  @override
  LogScope get scope => LogScope.bootstrap;
}
