import 'package:flutter/foundation.dart';

/// Фазы сценария, по которым экран выбирает данные и доступные действия.
enum BootstrapPhase {
  /// Операция ожидает получения данных или готовности зависимости.
  loading,

  /// Операция завершилась ошибкой и выводит сообщение.
  error,

  /// Выполняется повторная попытка.
  retrying,
}

/// Поддерживаемые варианты экрана инициализации приложения и их визуальное назначение.
enum BootstrapCurrentStep {
  /// Шаг подготовки навигации.
  navigation,

  /// Шаг подготовки обязательного компонента приложения.
  component,

  /// Шаг загрузки текущего локального профиля.
  profile,
}

/// Поддерживаемые варианты экрана инициализации приложения и их визуальное назначение.
enum BootstrapProblem {
  /// Причина, для которой нет отдельного сообщения.
  general,

  /// Обязательная зависимость недоступна в текущей попытке.
  dependencyUnavailable,

  /// Данные профиля не удалось получить.
  profileUnavailable,

  /// Операция не уложилась в заданное время ожидания.
  timedOut,

  /// Обнаружена несовместимая версия зависимости или данных.
  incompatibleVersion,

  /// Для продолжения требуется перезапуск.
  restartRequired,

  /// Попытка отменена владельцем или пользователем.
  cancelled,
}

/// Видимый шаг инициализации и причина, по которой запуск остановился.
@immutable
sealed class BootstrapScreenState {
  /// Создаёт неизменяемый снимок данных экрана инициализации приложения.
  const factory BootstrapScreenState({
    required BootstrapPhase phase,
    BootstrapProblem problem,
    BootstrapCurrentStep? currentStep,
  }) = _BootstrapScreenState;

  const BootstrapScreenState._({
    required this.phase,
    this.problem = BootstrapProblem.general,
    this.currentStep,
  });

  /// Текущая фаза сценария, по которой экран выбирает доступные действия и подсказки.
  final BootstrapPhase phase;

  /// Причина текущего сбоя, которую экран переводит в пользовательское сообщение.
  final BootstrapProblem problem;

  /// Видимый пользователю шаг. При null отдельная подпись шага скрыта.
  final BootstrapCurrentStep? currentStep;
}

final class _BootstrapScreenState extends BootstrapScreenState {
  const _BootstrapScreenState({
    required super.phase,
    super.problem,
    super.currentStep,
  }) : super._();
}
