import 'package:tournament_app/presentation/design_system/foundation/primitives/color_primitives.dart';

/// Постоянные соответствия между цветовыми ролями и оттенками палитры.
abstract final class ColorRolesPrimitives {
  /// Фон экрана под панелями и секциями.
  static const background = ColorPrimitives.graphite900;

  /// Фон контейнера поверх основного фона экрана.
  static const surface = ColorPrimitives.graphite800;

  /// Фон выступающей поверхности с повышенным визуальным приоритетом.
  static const surfaceRaised = ColorPrimitives.graphite700;

  /// Базовая граница поверхностей и элементов ввода.
  static const border = ColorPrimitives.graphite600;

  /// Граница для контраста на плотных или важных участках.
  static const borderStrong = ColorPrimitives.graphite500;

  /// Цвет основного читаемого текста.
  static const textPrimary = ColorPrimitives.graphite50;

  /// Цвет дополнительного текста с меньшим приоритетом.
  static const textSecondary = ColorPrimitives.graphite300;

  /// Цвет справочных подписей с приглушённой визуальной иерархией.
  static const textMuted = ColorPrimitives.graphite400;

  /// Фон недоступного элемента управления.
  static const disabledSurface = ColorPrimitives.graphite700;

  /// Цвет текста и иконок недоступного действия.
  static const disabledContent = ColorPrimitives.graphite400;

  /// Основной акцент для действий и выделяемого содержимого.
  static const accent = ColorPrimitives.gold400;

  /// Вариант акцента при наведении указателя.
  static const accentHovered = ColorPrimitives.gold200;

  /// Вариант акцента при удержании или нажатии.
  static const accentPressed = ColorPrimitives.gold500;

  /// Цвет отметки, показывающей фокус клавиатуры.
  static const focus = ColorPrimitives.gold200;

  /// Текст и иконки поверх основного акцентного фона.
  static const onAccent = ColorPrimitives.gold950;

  /// Фон акцентной области рядом с обычным содержимым.
  static const accentContainer = ColorPrimitives.gold900;

  /// Текст и иконки поверх акцентного контейнера.
  static const onAccentContainer = ColorPrimitives.gold100;

  /// Акцентный цвет для успешного исхода.
  static const success = ColorPrimitives.green300;

  /// Фоновый цвет контейнера для успешного исхода.
  static const successContainer = ColorPrimitives.green900;

  /// Текст и иконки поверх контейнера успеха.
  static const onSuccessContainer = ColorPrimitives.green100;

  /// Акцентный цвет для предупреждения.
  static const warning = ColorPrimitives.amber300;

  /// Фоновый цвет контейнера для предупреждения.
  static const warningContainer = ColorPrimitives.amber900;

  /// Текст и иконки поверх контейнера предупреждения.
  static const onWarningContainer = ColorPrimitives.amber100;

  /// Акцентный цвет для ошибки и опасного действия.
  static const danger = ColorPrimitives.red300;

  /// Фоновый цвет контейнера для ошибки и опасного действия.
  static const dangerContainer = ColorPrimitives.red900;

  /// Текст и иконки поверх контейнера ошибки.
  static const onDangerContainer = ColorPrimitives.red100;

  /// Акцентный цвет для информационного сообщения.
  static const information = ColorPrimitives.blue300;

  /// Фоновый цвет контейнера для информационного сообщения.
  static const informationContainer = ColorPrimitives.blue900;

  /// Текст и иконки поверх информационного контейнера.
  static const onInformationContainer = ColorPrimitives.blue100;
}
