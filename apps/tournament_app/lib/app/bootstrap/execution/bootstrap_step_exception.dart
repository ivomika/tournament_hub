import 'package:tournament_app/app/bootstrap/execution/bootstrap_failure_reason.dart';

/// Возвращает исполнителю известную причину отказа шага и политику повтора.
final class BootstrapStepException implements Exception {
  /// Сохраняет категорию отказа, допустимость повтора и исходную причину.
  const BootstrapStepException(
    this.reason, {
    required this.retryAllowed,
    this.cause,
  });

  /// Типизированная причина для диагностики и интерфейса.
  final BootstrapFailureReason reason;

  /// Указывает, можно ли повторить операцию этого шага.
  final bool retryAllowed;

  /// Исходное исключение зависимости, если оно известно.
  final Object? cause;
}
