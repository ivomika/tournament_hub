/// Причины отклонения плана или попытки повторно назначить его владельца.
enum BootstrapPlanIssue {
  /// Шаг подготовки обнаружен после отложенного шага.
  phaseOrder,

  /// План пытается выполнить другой владелец.
  alreadyOwned,
}

/// Сообщает об ошибке структуры или владения планом запуска.
final class BootstrapPlanException implements Exception {
  /// Сохраняет причину, по которой план нельзя выполнить.
  const BootstrapPlanException(this.issue);

  /// Причина отклонения плана.
  final BootstrapPlanIssue issue;
}
