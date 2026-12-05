/// Принятие записи не гарантирует доставку будущим удалённым адаптером.
sealed class LogSubmissionResult {
  /// Инициализирует общий контракт исхода обработки записи.
  const LogSubmissionResult();
}

/// Получатель принял запись без синхронного отказа.
final class LogAccepted extends LogSubmissionResult {
  /// Создаёт подтверждение приёма без сведений о дальнейшей доставке.
  const LogAccepted();
}

/// Получатель не смог принять запись. Вызывающий сценарий может продолжить работу.
final class LogRejected extends LogSubmissionResult {
  /// Сохраняет сбой приёма и соответствующий стек для диагностики.
  const LogRejected(this.error, this.stackTrace);

  /// Причина, по которой получатель отклонил запись.
  final Object error;

  /// Стек исходного сбоя приёма записи.
  final StackTrace stackTrace;
}
