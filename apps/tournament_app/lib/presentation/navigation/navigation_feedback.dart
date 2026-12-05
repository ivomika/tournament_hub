/// Итог обработки намерения навигацией приложения.
sealed class NavigationFeedback {
  /// Инициализирует общий контракт известных исходов навигации.
  const NavigationFeedback();
}

/// Навигация выполнила запрошенное действие.
final class NavigationAccepted extends NavigationFeedback {
  /// Подтверждает выполнение действия без дополнительных данных.
  const NavigationAccepted();
}

/// Guard отклонил переход из-за текущего маршрута или состояния приложения.
final class NavigationRejected extends NavigationFeedback {
  /// Фиксирует штатный отказ до выполнения перехода.
  const NavigationRejected();
}

/// Владелец отозвал намерение до его завершения.
final class NavigationCancelled extends NavigationFeedback {
  /// Завершает ожидание навигации после отмены.
  const NavigationCancelled();
}

/// Запись, из которой отправлен запрос, перестала быть действительной.
final class NavigationStale extends NavigationFeedback {
  /// Указывает, что выполнение запроса из прежней записи недоступно.
  const NavigationStale();
}

/// Причины конфликта между намерениями одного источника.
enum NavigationConflictReason {
  /// Из той же записи уже выполняется переход с другой целью или параметрами.
  competingTransition,
}

/// Координатор сохранил уже начатый переход и отклонил конкурирующий.
final class NavigationConflict extends NavigationFeedback {
  /// Сохраняет причину конфликта для вызывающей стороны.
  const NavigationConflict(this.reason);

  /// Условие, из-за которого нельзя принять второе намерение.
  final NavigationConflictReason reason;
}

/// Причины технического сбоя при выполнении принятого перехода.
enum NavigationFailureReason {
  /// Навигационный SDK не подтвердил выполнение перехода.
  routerUnavailable,
}

/// Выполнение разрешённого перехода закончилось технической ошибкой.
final class NavigationFailed extends NavigationFeedback {
  /// Сохраняет типизированную причину технического отказа.
  const NavigationFailed(this.reason);

  /// Причина, по которой переход не был успешно завершён.
  final NavigationFailureReason reason;
}
