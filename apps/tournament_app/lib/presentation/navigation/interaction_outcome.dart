/// Результат закрытия экрана или модального взаимодействия.
sealed class InteractionOutcome<Result extends Object> {
  /// Инициализирует общий контракт успешного результата, отмены и ошибки.
  const InteractionOutcome();

  /// Преобразует нативный nullable результат в исход взаимодействия.
  ///
  /// Null означает закрытие без подтверждения. Значение передаётся без изменений.
  factory InteractionOutcome.fromNullable(Result? value) {
    if (value == null) {
      return InteractionCancelled<Result>(
        InteractionCancellationReason.dismissed,
      );
    }
    return InteractionCompleted<Result>(value);
  }
}

/// Взаимодействие закрылось с подтверждённым значением.
final class InteractionCompleted<Result extends Object>
    extends InteractionOutcome<Result> {
  /// Возвращает выбранное значение без преобразования.
  const InteractionCompleted(this.value);

  /// Значение, которое подтвердил пользователь.
  final Result value;
}

/// Причины завершения взаимодействия без результата пользователя.
enum InteractionCancellationReason {
  /// Пользователь покинул экран или закрыл окно без подтверждения.
  dismissed,

  /// Вызывающая сторона явно запросила отмену взаимодействия.
  requested,

  /// Запись-владелец завершила работу до получения значения.
  ownerEnded,

  /// Взаимодействие заменено другой операцией.
  superseded,
}

/// Взаимодействие закончилось без подтверждённого значения.
final class InteractionCancelled<Result extends Object>
    extends InteractionOutcome<Result> {
  /// Фиксирует причину завершения без результата.
  const InteractionCancelled(this.reason);

  /// Различает закрытие пользователем, явную отмену и завершение владельца.
  final InteractionCancellationReason reason;
}

/// Причины отказа показать или завершить взаимодействие.
enum InteractionFailureReason {
  /// Запрос взаимодействия отклонён при проверке условий.
  rejected,

  /// Оболочка не смогла открыть визуальное взаимодействие.
  presentationUnavailable,
}

/// Взаимодействие не вернуло пользовательские данные из-за отказа.
final class InteractionFailed<Result extends Object>
    extends InteractionOutcome<Result> {
  /// Сохраняет типизированную причину отказа.
  const InteractionFailed(this.reason);

  /// Причина отсутствия подтверждённого результата.
  final InteractionFailureReason reason;
}
