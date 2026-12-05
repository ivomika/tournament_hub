/// Базовые размеры для сборки расширений темы дизайн-системы.
abstract final class MetricPrimitives {
  /// Толщина линии для рисунка иконки.
  static const glyphStroke = 1.8;

  /// Сторона внутренней сетки, в координатах которой задан рисунок иконки.
  static const glyphGrid = 24.0;

  /// Шаг шкалы отступов в 0 логических пикселей.
  static const spacingSpace0 = 0.0;

  /// Шаг шкалы отступов в 4 логических пикселей.
  static const spacingSpace4 = 4.0;

  /// Шаг шкалы отступов в 8 логических пикселей.
  static const spacingSpace8 = 8.0;

  /// Шаг шкалы отступов в 12 логических пикселей.
  static const spacingSpace12 = 12.0;

  /// Шаг шкалы отступов в 16 логических пикселей.
  static const spacingSpace16 = 16.0;

  /// Шаг шкалы отступов в 20 логических пикселей.
  static const spacingSpace20 = 20.0;

  /// Шаг шкалы отступов в 24 логических пикселей.
  static const spacingSpace24 = 24.0;

  /// Шаг шкалы отступов в 32 логических пикселей.
  static const spacingSpace32 = 32.0;

  /// Шаг шкалы отступов в 48 логических пикселей.
  static const spacingSpace48 = 48.0;

  /// Шаг шкалы отступов в 64 логических пикселей.
  static const spacingSpace64 = 64.0;

  /// Минимальная толщина обычной обводки.
  static const borderMetricsHairline = 1.0;

  /// Толщина обводки для визуально выделенного элемента.
  static const borderMetricsEmphasis = 2.0;

  /// Толщина фокусного кольца в режиме повышенной контрастности.
  static const borderMetricsHighContrastFocus = 3.0;

  /// Смещение фокусной линии относительно внешнего края элемента.
  static const borderMetricsFocusOffset = 4.0;

  /// Ширина окна, начиная с которой используется широкая раскладка.
  static const responsiveMobileToDesktopWidth = 740.0;

  /// Порог ширины для компактного варианта на настольном экране.
  static const responsiveCompactDesktopWidth = 1000.0;

  /// Порог ширины для размещения областей экрана рядом.
  static const responsiveWideCompositionWidth = 1100.0;

  /// Высота элемента управления в плотной раскладке.
  static const responsiveCompactControlHeight = 48.0;

  /// Высота элемента управления в сенсорной раскладке.
  static const responsiveTouchControlHeight = 56.0;

  /// Размер аватара для плотного контента с минимумом места.
  static const responsiveAvatarExtraSmall = 28.0;

  /// Размер аватара для плотных строк списка.
  static const responsiveAvatarSmall = 40.0;

  /// Размер аватара для обычной строки участника.
  static const responsiveAvatarMedium = 48.0;

  /// Размер аватара для выделенного участника в карточке.
  static const responsiveAvatarLarge = 64.0;

  /// Размер аватара для главной области профиля.
  static const responsiveAvatarProfile = 96.0;

  /// Размер аватара для отдельного портрета персонажа.
  static const responsiveAvatarPortrait = 112.0;

  /// Размер аватара для крупного акцента композиции.
  static const responsiveAvatarHero = 128.0;

  /// Размер иконки для плотного интерфейса.
  static const iconMetricsSmall = 16.0;

  /// Размер иконки для элемента со средним визуальным весом.
  static const iconMetricsMedium = 20.0;

  /// Размер иконки для обычного элемента управления.
  static const iconMetricsStandard = 24.0;

  /// Размер иконки для крупного действия.
  static const iconMetricsLarge = 32.0;

  /// Размер иконки с максимальным визуальным приоритетом.
  static const iconMetricsDisplay = 48.0;

  /// Размер иконки в центре главного блока.
  static const iconMetricsHero = 64.0;

  /// Размер инициалов аватара размером 28 логических пикселей.
  static const avatarFont28 = 12.0;

  /// Размер инициалов аватара размером 40 логических пикселей.
  static const avatarFont40 = 16.0;

  /// Размер инициалов аватара размером 48 логических пикселей.
  static const avatarFont48 = 18.0;

  /// Размер инициалов аватара размером 64 логических пикселей.
  static const avatarFont64 = 26.0;

  /// Размер инициалов аватара размером 96 логических пикселей.
  static const avatarFont96 = 36.0;

  /// Размер инициалов аватара размером 112 логических пикселей.
  static const avatarFont112 = 40.0;

  /// Размер инициалов аватара размером 128 логических пикселей.
  static const avatarFont128 = 44.0;

  /// Радиус углов аватара размером 28 логических пикселей.
  static const avatarRadius28 = 7.0;

  /// Радиус углов аватара размером 40 логических пикселей.
  static const avatarRadius40 = 10.0;

  /// Радиус углов аватара размером 48 логических пикселей.
  static const avatarRadius48 = 12.0;

  /// Радиус углов аватара размером 64 логических пикселей.
  static const avatarRadius64 = 16.0;

  /// Радиус углов аватара размером 96 логических пикселей.
  static const avatarRadius96 = 16.0;

  /// Радиус углов аватара размером 112 логических пикселей.
  static const avatarRadius112 = 16.0;

  /// Радиус углов аватара размером 128 логических пикселей.
  static const avatarRadius128 = 16.0;

  /// Множитель высоты строки с инициалами.
  static const avatarLineHeight = 1.0;

  /// Межбуквенный интервал инициалов в аватаре.
  static const avatarTracking = 0.0;
}
