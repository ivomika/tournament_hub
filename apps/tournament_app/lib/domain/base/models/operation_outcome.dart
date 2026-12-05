import 'package:tournament_app/domain/base/models/operation_cancellation_reason.dart';

/// Завершённый исход операции, независимо от длительности cleanup.
sealed class OperationOutcome<Result> {
  /// Инициализирует общий контракт конкретного исхода.
  const OperationOutcome();
}

/// Результат успешно передан обработчику владельца.
final class OperationCompleted<Result> extends OperationOutcome<Result> {
  /// Сохраняет значение, которое было передано обработчику.
  const OperationCompleted(this.value);

  /// Значение завершённой операции, включая null, если тип его допускает.
  final Result value;
}

/// Источник или синхронный обработчик операции завершился ошибкой.
final class OperationFailed<Result> extends OperationOutcome<Result> {
  /// Сохраняет ошибку и соответствующий стек для повторного выброса или диагностики.
  const OperationFailed(this.error, this.stackTrace);

  /// Объект исходной ошибки либо ошибки обработчика, если обработчик сам завершился сбоем.
  final Object error;

  /// Стек, полученный одновременно с [error].
  final StackTrace stackTrace;
}

/// Доставка результата прекращена по запросу либо из-за закрытия владельца.
final class OperationCancelled<Result> extends OperationOutcome<Result> {
  /// Фиксирует причину прекращения доставки независимо от завершения очистки.
  const OperationCancelled(this.reason);

  /// Причина отмены, известная владельцу результата.
  final OperationCancellationReason reason;
}
