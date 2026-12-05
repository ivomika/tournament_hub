/// Результат применения готового эффекта на стороне роутера.
sealed class NavigationExecutionResult {
  /// Инициализирует общий контракт результата выполнения.
  const NavigationExecutionResult();
}

/// Роутер принял переданный эффект.
final class NavigationExecutionSucceeded extends NavigationExecutionResult {
  /// Подтверждает успешное применение навигационного действия.
  const NavigationExecutionSucceeded();
}

/// Технические причины, по которым эффект не применён.
enum NavigationExecutionFailure {
  /// Текущее состояние роутера не позволяет применить эффект.
  routerUnavailable,
}

/// Роутер не смог применить эффект и вернул типизированную причину.
final class NavigationExecutionFailed extends NavigationExecutionResult {
  /// Фиксирует техническую причину отказа.
  const NavigationExecutionFailed(this.reason);

  /// Причина, используемая координатором для результата намерения.
  final NavigationExecutionFailure reason;
}
