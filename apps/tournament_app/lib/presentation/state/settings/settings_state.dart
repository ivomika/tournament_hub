import 'package:flutter/foundation.dart';

/// Поддерживаемые варианты экрана настроек приложения и их визуальное назначение.
enum AppearanceChoice {
  /// Тёмная палитра, независимая от системного выбора.
  dark,

  /// Светлая палитра, независимая от системного выбора.
  light,

  /// Значение определяется системными настройками.
  system,
}

/// Поддерживаемые варианты экрана настроек приложения и их визуальное назначение.
enum LanguageChoice {
  /// Интерфейс на русском языке.
  russian,

  /// Интерфейс на английском языке.
  english,
}

/// Текущие настройки внешнего вида и языка, показанные в интерфейсе.
@immutable
sealed class SettingsScreenState {
  /// Создаёт неизменяемый снимок данных экрана настроек приложения.
  const factory SettingsScreenState({
    required AppearanceChoice appearance,
    required LanguageChoice language,
  }) = _SettingsScreenState;

  const SettingsScreenState._({
    required this.appearance,
    required this.language,
  });

  /// Текущий выбор оформления для представления настроек.
  final AppearanceChoice appearance;

  /// Текущий выбор языка для представления настроек.
  final LanguageChoice language;
}

final class _SettingsScreenState extends SettingsScreenState {
  const _SettingsScreenState({
    required super.appearance,
    required super.language,
  }) : super._();
}
