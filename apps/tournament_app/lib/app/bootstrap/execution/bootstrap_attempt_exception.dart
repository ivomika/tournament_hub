/// Сохраняет первоначальный отказ, если abort тоже завершился ошибкой.
final class BootstrapAttemptException implements Exception {
  /// Сохраняет исходную ошибку и неизменяемую копию ошибок очистки.
  BootstrapAttemptException(
    this.error,
    this.stackTrace,
    Iterable<Object> errors,
  ) : cleanupErrors = List.unmodifiable(errors);

  /// Изначальная причина отказа шага.
  final Object error;

  /// Стек исходного отказа.
  final StackTrace stackTrace;

  /// Ошибки освобождения ресурсов после отказа.
  final List<Object> cleanupErrors;
}
