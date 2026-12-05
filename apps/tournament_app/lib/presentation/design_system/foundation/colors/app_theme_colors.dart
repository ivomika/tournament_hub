import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/colors/app_status_colors.dart';
import 'package:tournament_app/presentation/design_system/foundation/theme/theme_extensions.dart';

/// Семантические цвета поверхностей, текста и действий основной темы.
class AppThemeColors {
  /// Создаёт элемент с переданными настройками отображения.
  const AppThemeColors(this.theme);

  /// Расширение темы, которое используется при отрисовке компонента.
  final ThemeData theme;

  /// Фон экрана под панелями и секциями.
  Color get background => theme.scaffoldBackgroundColor;

  /// Фон контейнера поверх основного фона экрана.
  Color get surface => theme.colorScheme.surface;

  /// Фон выступающей поверхности с повышенным визуальным приоритетом.
  Color get surfaceRaised => theme.colorScheme.surfaceContainerHigh;

  /// Базовая граница поверхностей и элементов ввода.
  Color get border => theme.colorScheme.outlineVariant;

  /// Граница для контраста на плотных или важных участках.
  Color get borderStrong => theme.colorScheme.outline;

  /// Цвет основного читаемого текста.
  Color get textPrimary => theme.colorScheme.onSurface;

  /// Цвет дополнительного текста с меньшим приоритетом.
  Color get textSecondary => theme.colorScheme.onSurfaceVariant;

  /// Цвет справочных подписей с приглушённой визуальной иерархией.
  Color get textMuted => theme.disabledColor;

  /// Фон недоступного элемента управления.
  Color get disabledSurface => theme.colorScheme.surfaceContainerHigh;

  /// Цвет текста и иконок недоступного действия.
  Color get disabledContent => theme.disabledColor;

  /// Основной акцент для действий и выделяемого содержимого.
  Color get accent => theme.colorScheme.primary;

  /// Вариант акцента при наведении указателя.
  Color get accentHovered => theme.hoverColor;

  /// Вариант акцента при удержании или нажатии.
  Color get accentPressed => theme.highlightColor;

  /// Цвет отметки, показывающей фокус клавиатуры.
  Color get focus => theme.focusColor;

  /// Текст и иконки поверх основного акцентного фона.
  Color get onAccent => theme.colorScheme.onPrimary;

  /// Фон акцентной области рядом с обычным содержимым.
  Color get accentContainer => theme.colorScheme.primaryContainer;

  /// Текст и иконки поверх акцентного контейнера.
  Color get onAccentContainer => theme.colorScheme.onPrimaryContainer;

  /// Акцентный цвет для ошибки и опасного действия.
  Color get danger => theme.colorScheme.error;

  /// Фоновый цвет контейнера для ошибки и опасного действия.
  Color get dangerContainer => theme.colorScheme.errorContainer;

  /// Текст и иконки поверх контейнера ошибки.
  Color get onDangerContainer => theme.colorScheme.onErrorContainer;

  /// Акцентный цвет для информационного сообщения.
  Color get information => theme.colorScheme.secondary;

  /// Фоновый цвет контейнера для информационного сообщения.
  Color get informationContainer => theme.colorScheme.secondaryContainer;

  /// Текст и иконки поверх информационного контейнера.
  Color get onInformationContainer => theme.colorScheme.onSecondaryContainer;

  /// Акцентный цвет для успешного исхода.
  Color get success => ThemeExtensions.require<AppStatusColors>(theme).success;

  /// Фоновый цвет контейнера для успешного исхода.
  Color get successContainer =>
      ThemeExtensions.require<AppStatusColors>(theme).successContainer;

  /// Текст и иконки поверх контейнера успеха.
  Color get onSuccessContainer =>
      ThemeExtensions.require<AppStatusColors>(theme).onSuccessContainer;

  /// Акцентный цвет для предупреждения.
  Color get warning => ThemeExtensions.require<AppStatusColors>(theme).warning;

  /// Фоновый цвет контейнера для предупреждения.
  Color get warningContainer =>
      ThemeExtensions.require<AppStatusColors>(theme).warningContainer;

  /// Текст и иконки поверх контейнера предупреждения.
  Color get onWarningContainer =>
      ThemeExtensions.require<AppStatusColors>(theme).onWarningContainer;

  /// Голубой акцент для портрета персонажа.
  Color get characterIce =>
      ThemeExtensions.require<AppStatusColors>(theme).characterIce;

  /// Сиреневый акцент для портрета персонажа.
  Color get characterFan =>
      ThemeExtensions.require<AppStatusColors>(theme).characterFan;

  /// Бирюзовый акцент для портрета персонажа.
  Color get characterStorm =>
      ThemeExtensions.require<AppStatusColors>(theme).characterStorm;
}
