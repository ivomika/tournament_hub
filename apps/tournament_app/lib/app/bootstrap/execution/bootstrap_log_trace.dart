import 'package:tournament_app/app/bootstrap/execution/bootstrap_plan_step.dart';
import 'package:tournament_app/domain/domain.dart';

/// Связывает диагностические события запуска с фазой и конкретным типом шага.
final class BootstrapLogTrace {
  /// Создаёт трассировку с необязательным получателем событий.
  const BootstrapLogTrace(this.logger);

  /// Получатель диагностики bootstrap. При null трассировка отключена.
  final BootstrapLogger? logger;

  /// Регистрирует событие запуска с этапом, причиной отказа и доступным стеком.
  void step(
    BootstrapLogEvent event,
    BootstrapPlanStep step, {
    Duration? elapsed,
    Object? error,
    StackTrace? stackTrace,
  }) {
    final duration = elapsed == null
        ? ''
        : '\nДлительность: ${elapsed.inMilliseconds} мс';
    logger?.log(
      event,
      level: event == BootstrapLogEvent.stepFailed
          ? LogLevel.error
          : LogLevel.info,
      message: 'Шаг: ${step.stepType}\nФаза: ${step.placement.name}$duration',
      error: error,
      stackTrace: stackTrace,
    );
  }

  /// Передаёт готовое событие получателю диагностики.
  void event(BootstrapLogEvent event) => logger?.log(event);
}
