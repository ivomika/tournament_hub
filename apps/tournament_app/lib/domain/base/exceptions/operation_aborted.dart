import 'package:tournament_app/domain/base/models/operation_cancellation_reason.dart';

/// Причина прерывания отменённого шага сценария.
/// Позволяет владельцу отличить отмену от сбоя источника.
final class OperationAborted implements Exception {
  /// Переносит причину отмены внутреннего шага в исключение сценария.
  const OperationAborted(this.reason);

  /// Причина, по которой шаг перестал ждать и доставлять результат.
  final OperationCancellationReason reason;
}
