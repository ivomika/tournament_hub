import 'package:tournament_app/app/bootstrap/execution/bootstrap_attempt_exception.dart';
import 'package:tournament_app/app/bootstrap/execution/bootstrap_failure_reason.dart';
import 'package:tournament_app/app/bootstrap/execution/bootstrap_step_exception.dart';

/// Описывает отказ шага и возможность продолжить запуск из контрольной точки.
final class BootstrapFailure {
  /// Сохраняет причину запуска, исходную диагностику и отдельные ошибки очистки.
  const BootstrapFailure({
    required this.reason,
    required this.retryAllowed,
    required this.error,
    required this.stackTrace,
    this.cleanupErrors = const [],
  });

  /// Классифицирует отказ, сохраняя первоначальную ошибку даже при сбое очистки.
  factory BootstrapFailure.fromError(Object error, StackTrace stackTrace) {
    if (error is BootstrapAttemptException) {
      final failure = BootstrapFailure.fromError(error.error, error.stackTrace);
      return BootstrapFailure(
        reason: failure.reason,
        retryAllowed: false,
        error: failure.error,
        stackTrace: failure.stackTrace,
        cleanupErrors: error.cleanupErrors,
      );
    }
    if (error is BootstrapStepException) {
      return BootstrapFailure(
        reason: error.reason,
        retryAllowed: error.retryAllowed,
        error: error,
        stackTrace: stackTrace,
      );
    }
    return BootstrapFailure(
      reason: BootstrapFailureReason.unexpected,
      retryAllowed: true,
      error: error,
      stackTrace: stackTrace,
    );
  }

  /// Классифицированная причина отказа запуска.
  final BootstrapFailureReason reason;

  /// Разрешает повтор шага с сохранённых контрольных точек.
  final bool retryAllowed;

  /// Исходная ошибка, пригодная для диагностики.
  final Object error;

  /// Стек исходного отказа.
  final StackTrace stackTrace;

  /// Ошибки освобождения ресурсов после сбоя.
  final List<Object> cleanupErrors;
}
