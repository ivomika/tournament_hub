import 'package:flutter/foundation.dart';

/// Фазы сценария, по которым экран выбирает данные и доступные действия.
enum ProfileEditPhase {
  /// Ввод открыт и ожидает подтверждения.
  editing,

  /// Введённое имя не прошло проверку.
  invalidName,

  /// Запись выполняется, повторная отправка заблокирована.
  saving,

  /// Запись или её завершение не удалось; можно повторить действие.
  saveError,

  /// Данные сохранены, но завершить переход не удалось.
  navigationError,

  /// Запись подтверждена и показан завершающий этап.
  completed,
}

/// Черновик редактирования профиля и состояние его сохранения.
@immutable
sealed class ProfileEditScreenState {
  /// Создаёт неизменяемый снимок данных редактирования имени профиля.
  const factory ProfileEditScreenState({
    required ProfileEditPhase phase,
    String name,
  }) = _ProfileEditScreenState;

  const ProfileEditScreenState._({required this.phase, this.name = ''});

  /// Текущая фаза сценария, по которой экран выбирает доступные действия и подсказки.
  final ProfileEditPhase phase;

  /// Сохранённое имя при открытии и черновик после первого изменения.
  final String name;

  /// Блокирует изменение черновика при сохранении или после успешной записи.
  bool get busy =>
      phase == ProfileEditPhase.saving || phase == ProfileEditPhase.completed;
}

final class _ProfileEditScreenState extends ProfileEditScreenState {
  const _ProfileEditScreenState({required super.phase, super.name}) : super._();
}
