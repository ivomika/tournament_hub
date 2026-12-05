import 'dart:async';

import 'package:tournament_app/app/navigation/coordination/navigation_entry_id.dart';
import 'package:tournament_app/presentation/navigation/interaction_outcome.dart';

/// Исход попытки опубликовать результат для привязанной записи.
enum InteractionCompletion {
  /// Канал впервые принял допустимый результат.
  accepted,

  /// Указанная запись не владеет этим взаимодействием.
  wrongEntry,

  /// Итог уже опубликован или закрытие запущено.
  alreadyCompleted,
}

/// Publisher принадлежит app; child state получает отдельный completion port.
final class InteractionResultChannel<Result extends Object> {
  /// Создаёт канал, принимающий значение только от указанной записи.
  InteractionResultChannel(this.entryId);

  /// Запись, которой разрешено завершить взаимодействие значением.
  final NavigationEntryId entryId;
  final _completion = Completer<InteractionOutcome<Result>>();

  /// Ожидание окончательного значения, отмены или технического сбоя.
  Future<InteractionOutcome<Result>> get result => _completion.future;

  /// Показывает, что итог был опубликован и больше не изменится.
  bool get isCompleted => _completion.isCompleted;

  /// Публикует значение, только если запись совпадает и канал ещё открыт.
  InteractionCompletion complete(NavigationEntryId source, Result value) {
    if (source != entryId) return InteractionCompletion.wrongEntry;
    return _finish(InteractionCompleted<Result>(value));
  }

  /// Завершает ожидание типизированной отменой.
  InteractionCompletion cancel(InteractionCancellationReason reason) =>
      _finish(InteractionCancelled<Result>(reason));

  /// Завершает ожидание технической ошибкой.
  InteractionCompletion fail(InteractionFailureReason reason) =>
      _finish(InteractionFailed<Result>(reason));

  InteractionCompletion _finish(InteractionOutcome<Result> outcome) {
    if (_completion.isCompleted) return InteractionCompletion.alreadyCompleted;
    _completion.complete(outcome);
    return InteractionCompletion.accepted;
  }
}
