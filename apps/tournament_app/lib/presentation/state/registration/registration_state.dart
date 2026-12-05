import 'package:flutter/foundation.dart';

/// Фазы сценария, по которым экран выбирает данные и доступные действия.
enum RegistrationPhase {
  /// Ввод открыт и ожидает подтверждения.
  editing,

  /// Введённое имя не прошло проверку.
  invalidName,

  /// Запись выполняется, повторная отправка заблокирована.
  saving,

  /// Запись или её завершение не удалось; можно повторить действие.
  saveError,

  /// Запись подтверждена и показан завершающий этап.
  completed,
}

/// Черновик первого имени и текущий этап регистрации.
@immutable
sealed class RegistrationScreenState {
  /// Создаёт неизменяемый снимок данных экрана регистрации.
  const factory RegistrationScreenState({
    String name,
    RegistrationPhase phase,
  }) = _RegistrationScreenState;

  const RegistrationScreenState._({
    this.name = '',
    this.phase = RegistrationPhase.editing,
  });

  /// Введённое имя до нормализации в сценарии регистрации.
  final String name;

  /// Текущая фаза сценария, по которой экран выбирает доступные действия и подсказки.
  final RegistrationPhase phase;

  /// Запрещает повторную отправку и ввод во время сохранения или завершения регистрации.
  bool get busy =>
      phase == RegistrationPhase.saving || phase == RegistrationPhase.completed;
}

final class _RegistrationScreenState extends RegistrationScreenState {
  const _RegistrationScreenState({super.name, super.phase}) : super._();
}
