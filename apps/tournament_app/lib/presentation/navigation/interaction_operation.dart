import 'dart:async';

import 'package:tournament_app/presentation/navigation/interaction_outcome.dart';
import 'package:tournament_app/presentation/navigation/navigation_feedback.dart';

/// Позволяет дождаться открытия и получить результат отдельного взаимодействия.
///
/// Владелец привязывает завершение и отмену к конкретному экрану или окну.
final class InteractionOperation<Result extends Object> {
  /// Связывает ожидания с функцией отмены, которая закрывает это взаимодействие.
  InteractionOperation({
    required this.transition,
    required this.result,
    required this._onCancel,
  });

  /// Итог попытки открытия, доступный до того, как пользователь вернёт данные.
  final Future<NavigationFeedback> transition;

  /// Данные пользователя, типизированная отмена либо отказ взаимодействия.
  final Future<InteractionOutcome<Result>> result;
  final Future<void> Function() _onCancel;
  Future<void>? _cancellation;

  /// Владелец закрывает собственное взаимодействие и завершает его ожидания.
  /// Ошибка cleanup возвращается вызывающему; повторная отмена его не запускает.
  Future<void> cancel() {
    final cancellation = _cancellation;
    if (cancellation != null) return cancellation;

    final completion = Completer<void>();
    _cancellation = completion.future;
    completion.complete(Future<void>.sync(_onCancel));
    return completion.future;
  }
}
