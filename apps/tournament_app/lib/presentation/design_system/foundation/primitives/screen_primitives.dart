/// Базовые значения геометрии экранной раскладки, из которых собираются токены темы.
abstract final class ScreenPrimitives {
  /// Минимальная высота контента на широком экране в логических пикселях.
  static const desktopContentMinHeight = 720.0;

  /// Размер логотипа экрана для компоновки и отображения.
  static const screenBrandSize = 24.0;

  /// Множитель высоты строки для логотипа экрана.
  static const screenBrandLine = 1.0;

  /// Межбуквенный интервал для логотипа экрана.
  static const screenBrandTracking = -0.02;

  /// Высота выделенной строки рейтинга в логических пикселях.
  static const rankFeaturedHeight = 220.0;

  /// Высота обычной строки рейтинга в логических пикселях.
  static const rankRegularHeight = 116.0;

  /// Размер имени в выделенной строке рейтинга.
  static const rankFeaturedName = 36.0;

  /// Размер значения в выделенной строке рейтинга.
  static const rankFeaturedValue = 56.0;

  /// Размер заголовка блока о турнире на экране итогов для компоновки и отображения.
  static const resultsContextTitleSize = 32.0;

  /// Размер заголовка блока о турнире на экране чемпиона для компоновки и отображения.
  static const championContextTitleSize = 32.0;

  /// Размер портрета участника для чемпиона в широкой раскладке.
  static const championDesktopAvatar = 180.0;

  /// Размер портрета участника для чемпиона в мобильной раскладке.
  static const championMobileAvatar = 176.0;

  /// Размер имени чемпиона в широкой раскладке для компоновки и отображения.
  static const championDesktopNameSize = 56.0;

  /// Размер имени чемпиона в мобильной раскладке для компоновки и отображения.
  static const championMobileNameSize = 48.0;

  /// Высота экрана чемпиона в логических пикселях.
  static const championHeight = 500.0;

  /// Размер портрета участника для участника на экране результата в широкой раскладке.
  static const resultDesktopAvatar = 104.0;

  /// Ширина содержимого экрана результата в логических пикселях.
  static const resultContentWidth = 600.0;

  /// Коэффициент при расчёте геометрии для области исхода матча.
  static const resultOutcomeFactor = 2.8;

  /// Шаг фоновой сетки в логических пикселях.
  static const bracketGrid = 20.0;

  /// Размер отметки фоновой сетки.
  static const bracketDot = 0.7;

  /// Толщина соединительной линии между матчами.
  static const bracketStroke = 1.5;

  /// Минимальный пользовательский масштаб турнирной сетки.
  static const bracketScaleMin = 0.2;

  /// Максимальный пользовательский масштаб турнирной сетки.
  static const bracketScaleMax = 1.6;

  /// Изменение масштаба сетки за одно нажатие.
  static const bracketScaleStep = 0.15;

  /// Половина ширины узла для расчёта его горизонтальных координат.
  static const bracketNodeHalf = 110.0;

  /// Половина высоты узла для расчёта его вертикальных координат.
  static const bracketNodeHalfHeight = 58.0;

  /// Размер имени участника матча в широкой раскладке для компоновки и отображения.
  static const matchDesktopNameSize = 36.0;

  /// Коэффициент при расчёте геометрии для имени участника матча в мобильной раскладке.
  static const matchMobileNameFactor = 0.06;

  /// Размер портрета участника для участника матча в широкой раскладке.
  static const matchDesktopAvatar = 144.0;

  /// Размер портрета участника для участника матча в мобильной раскладке.
  static const matchMobileAvatar = 112.0;

  /// Ширина модальной нижней панели в логических пикселях.
  static const modalSheetWidth = 760.0;

  /// Ограничивающий отступ для края окна при размещении модального содержимого.
  static const modalViewportInset = 120.0;

  /// Высота модального окна в мобильной раскладке в логических пикселях.
  static const modalMobileMinHeight = 540.0;

  /// Высота панели турнира над составом участников в логических пикселях.
  static const rosterContextHeight = 300.0;

  /// Относительная доля свободного пространства для широкой панели композиции.
  static const widePaneFlex = 7;

  /// Относительная доля свободного пространства для узкой панели композиции.
  static const narrowPaneFlex = 5;

  /// Число колонок для сетки.
  static const gridColumns = 2;

  /// Число колонок для вертикальной раскладки.
  static const stackColumns = 1;

  /// Высота выделенного блока истории в логических пикселях.
  static const historyFeatureHeight = 260.0;

  /// Высота карточки турнира в истории в логических пикселях.
  static const historyCardHeight = 172.0;

  /// Высота главной карточки истории в логических пикселях.
  static const historyProminentHeight = 220.0;

  /// Высота строки версии на экране «О приложении» в логических пикселях.
  static const aboutVersionHeight = 140.0;

  /// Высота строки правил на экране «О приложении» в логических пикселях.
  static const aboutRulesHeight = 280.0;

  /// Высота экрана «О приложении» в логических пикселях.
  static const aboutHeight = 460.0;

  /// Высота настроек в логических пикселях.
  static const settingsHeight = 340.0;

  /// Размер главного блока дополнительной области для компоновки и отображения.
  static const secondaryHeroSize = 64.0;

  /// Ширина простого экрана в логических пикселях.
  static const simpleWidth = 880.0;

  /// Внутренний отступ для простого экрана.
  static const simplePadding = 40.0;

  /// Относительная доля свободного пространства для вводного блока простого экрана.
  static const simpleIntroFlex = 8;

  /// Относительная доля свободного пространства для формы на простом экране.
  static const simpleFormFlex = 12;

  /// Высота кнопки перехода к профилю в логических пикселях.
  static const profileLinkHeight = 112.0;

  /// Размер имени профиля для компоновки и отображения.
  static const profileNameSize = 64.0;

  /// Размер вспомогательного текста на главной для компоновки и отображения.
  static const homeMetaSize = 22.0;

  /// Относительная доля свободного пространства для основной области главного экрана.
  static const homePrimaryFlex = 2;

  /// Относительная доля свободного пространства для дополнительной области главного экрана.
  static const homeSecondaryFlex = 1;

  /// Ширина заголовка главного экрана в логических пикселях.
  static const homeTitleWidth = 480.0;

  /// Высота основного действия на главной в логических пикселях.
  static const homeActionHeight = 80.0;

  /// Свободное место над содержимым экрана запуска.
  static const bootTop = 144.0;

  /// Высота логотипа на экране запуска в логических пикселях.
  static const bootBrandHeight = 160.0;

  /// Высота подсказки на экране запуска в логических пикселях.
  static const bootCueHeight = 64.0;

  /// Размер шрифта для экрана запуска.
  static const bootFont = 56.0;

  /// Отступ между элементами экрана запуска.
  static const bootGap = 48.0;

  /// Ширина кнопки быстрого действия в логических пикселях.
  static const utilityWidth = 640.0;

  /// Высота кнопки быстрого действия в логических пикселях.
  static const utilityHeight = 360.0;

  /// Верхний отступ быстрого действия от границы композиции.
  static const utilityTop = 64.0;

  /// Место, зарезервированное рядом с быстрым действием.
  static const utilityReserve = 128.0;

  /// Размер области касания для быстрого действия.
  static const utilityAction = 260.0;

  /// Размер центрального акцента на широком экране.
  static const desktopHero = 80.0;

  /// Размер центрального акцента на узком экране.
  static const mobileHero = 60.0;

  /// Множитель высоты строки для главного блока.
  static const heroLine = 1.02;

  /// Межбуквенный интервал для главного блока.
  static const heroTracking = -0.04;

  /// Относительная доля свободного пространства для основной области.
  static const primaryFlex = 18;

  /// Относительная доля свободного пространства для дополнительной области.
  static const secondaryFlex = 10;

  /// Высота логотипа в логических пикселях.
  static const brandHeight = 72.0;

  /// Ширина формы в логических пикселях.
  static const formWidth = 560.0;
}
