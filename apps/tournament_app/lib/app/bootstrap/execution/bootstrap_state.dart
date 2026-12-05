import 'package:tournament_app/app/bootstrap/execution/bootstrap_failure.dart';
import 'package:tournament_app/app/bootstrap/execution/bootstrap_session.dart';
import 'package:tournament_app/app/bootstrap/execution/bootstrap_step.dart';

/// Стадия выполнения плана, наблюдаемая подписчиками исполнителя.
sealed class BootstrapState<Output> {
  /// Инициализирует общий контракт вариантов состояния запуска.
  const BootstrapState();
}

/// Начальное состояние до команды запуска.
final class BootstrapIdle<Output> extends BootstrapState<Output> {
  /// Представляет исполнителя, ещё не приступившего к плану.
  const BootstrapIdle();
}

/// Вид попытки шага для диагностики и индикации прогресса.
enum BootstrapRunKind {
  /// Первая попытка выполнения шага.
  initial,

  /// Повтор ранее остановившего запуск шага.
  retry,
}

/// Не завершённая попытка выполнения конкретного шага.
final class BootstrapRunning<Output> extends BootstrapState<Output> {
  /// Фиксирует тип, размещение и вид активного шага.
  const BootstrapRunning(this.stepType, this.placement, this.kind);

  /// Конкретный тип шага, к которому относится состояние.
  final Type stepType;

  /// Фаза плана, в которой выполняется этот шаг.
  final BootstrapPlacement placement;

  /// Различает первый запуск шага и попытку повтора.
  final BootstrapRunKind kind;
}

/// Все подготовительные шаги завершены. Исполнитель ждёт показа интерфейса.
final class BootstrapAwaitingApplication<Output>
    extends BootstrapState<Output> {
  /// Отмечает точку передачи управления перед выполнением второй фазы.
  const BootstrapAwaitingApplication();
}

/// Текущий шаг завершился ошибкой с диагностикой и признаком возможности повтора.
final class BootstrapFailed<Output> extends BootstrapState<Output> {
  /// Связывает ошибку с типом отказавшего шага и фазой плана.
  const BootstrapFailed(this.stepType, this.placement, this.failure);

  /// Конкретный тип шага, к которому относится состояние.
  final Type stepType;

  /// Фаза плана, в которой выполняется этот шаг.
  final BootstrapPlacement placement;

  /// Диагностика сбоя с исходной причиной и правилами повтора.
  final BootstrapFailure failure;

  /// Показывает, что отказ допускает повтор после запуска интерфейса.
  bool get canRetry =>
      placement == BootstrapPlacement.afterApplication && failure.retryAllowed;
}

/// Продолжение невозможно из-за утративших пригодность ресурсов.
final class BootstrapRestartRequired<Output> extends BootstrapState<Output> {
  /// Указывает шаг с недоступной контрольной точкой.
  const BootstrapRestartRequired(this.stepType);

  /// Конкретный тип шага, к которому относится состояние.
  final Type stepType;
}

/// План завершён, результат передан сессии приложения.
final class BootstrapReady<Output> extends BootstrapState<Output> {
  /// Принимает открытую сессию успешного запуска.
  const BootstrapReady(this.session);

  /// Сессия, владеющая итоговым значением и ресурсами.
  final BootstrapSession<Output> session;
}

/// Владелец остановил запуск до успешного завершения.
final class BootstrapCancelled<Output> extends BootstrapState<Output> {
  /// Отмечает завершение попытки отменой.
  const BootstrapCancelled();
}
