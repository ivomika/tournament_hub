import 'package:tournament_app/presentation/design_system/foundation/borders/app_border_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/layout/foundation_layout.dart';
import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_responsive.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_screen_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/spacing/app_spacing.dart';
import 'package:tournament_app/presentation/design_system/foundation/shape/app_shape.dart';

/// Параметры оформления адаптивного экрана с основным и дополнительным содержимым.
class AppScreenLayoutTheme {
  /// Читает метрики ширины окна и масштаба текста для размещения зон экрана.
  AppScreenLayoutTheme.of(BuildContext context) {
    final theme = Theme.of(context),
        runtimeSpacing = theme.extension<AppSpacing>()!,
        runtimeResponsive = theme.extension<AppResponsive>()!,
        runtimeScreenMetrics = theme.extension<AppScreenMetrics>()!;
    start = runtimeScreenMetrics.start;
    stretch = runtimeScreenMetrics.stretch;
    centerCross = runtimeScreenMetrics.centerCross;
    centerMain = runtimeScreenMetrics.centerMain;
    startMain = runtimeScreenMetrics.startMain;
    spaceBetween = runtimeScreenMetrics.spaceBetween;
    centerAlign = runtimeScreenMetrics.centerAlign;
    rightAlign = runtimeScreenMetrics.rightAlign;
    topLeft = runtimeScreenMetrics.topLeft;
    min = runtimeScreenMetrics.min;
    max = runtimeScreenMetrics.max;
    centerText = runtimeScreenMetrics.centerText;
    leftText = runtimeScreenMetrics.leftText;
    fullWidth = theme.extension<FoundationLayout>()!.fullWidth;
    bottomAlign = runtimeScreenMetrics.bottomAlign;
    homeTitleWidth = runtimeScreenMetrics.homeTitleWidth;
    homeActionHeight = runtimeScreenMetrics.homeActionHeight;
    homeMetaSize = runtimeScreenMetrics.homeMetaSize;
    homePrimaryFlex = runtimeScreenMetrics.homePrimaryFlex;
    homeSecondaryFlex = runtimeScreenMetrics.homeSecondaryFlex;
    profileLinkHeight = runtimeScreenMetrics.profileLinkHeight;
    profileNameSize = runtimeScreenMetrics.profileNameSize;
    simpleWidth = runtimeScreenMetrics.simpleWidth;
    simplePadding = runtimeScreenMetrics.simplePadding;
    simpleIntroFlex = runtimeScreenMetrics.simpleIntroFlex;
    simpleFormFlex = runtimeScreenMetrics.simpleFormFlex;
    settingsHeight = runtimeScreenMetrics.settingsHeight;
    secondaryHeroSize = runtimeScreenMetrics.secondaryHeroSize;
    aboutHeight = runtimeScreenMetrics.aboutHeight;
    aboutVersionHeight = runtimeScreenMetrics.aboutVersionHeight;
    aboutRulesHeight = runtimeScreenMetrics.aboutRulesHeight;
    gridColumns = runtimeScreenMetrics.gridColumns;
    stackColumns = runtimeScreenMetrics.stackColumns;
    historyFeatureHeight = runtimeScreenMetrics.historyFeatureHeight;
    historyCardHeight = runtimeScreenMetrics.historyCardHeight;
    historyProminentHeight = runtimeScreenMetrics.historyProminentHeight;
    widePaneFlex = runtimeScreenMetrics.widePaneFlex;
    narrowPaneFlex = runtimeScreenMetrics.narrowPaneFlex;
    rosterContextHeight = runtimeScreenMetrics.rosterContextHeight;
    modalSheetWidth = runtimeScreenMetrics.modalSheetWidth;
    modalViewportInset = runtimeScreenMetrics.modalViewportInset;
    modalMobileMinHeight = runtimeScreenMetrics.modalMobileMinHeight;
    matchDesktopNameSize = runtimeScreenMetrics.matchDesktopNameSize;
    matchMobileNameFactor = runtimeScreenMetrics.matchMobileNameFactor;
    matchDesktopAvatar = runtimeScreenMetrics.matchDesktopAvatar;
    matchMobileAvatar = runtimeScreenMetrics.matchMobileAvatar;
    bracketGrid = runtimeScreenMetrics.bracketGrid;
    bracketDot = runtimeScreenMetrics.bracketDot;
    bracketStroke = runtimeScreenMetrics.bracketStroke;
    bracketScaleMin = runtimeScreenMetrics.bracketScaleMin;
    bracketScaleMax = runtimeScreenMetrics.bracketScaleMax;
    bracketScaleStep = runtimeScreenMetrics.bracketScaleStep;
    bracketNodeHalf = runtimeScreenMetrics.bracketNodeHalf;
    bracketNodeHalfHeight = runtimeScreenMetrics.bracketNodeHalfHeight;
    resultDesktopAvatar = runtimeScreenMetrics.resultDesktopAvatar;
    resultContentWidth = runtimeScreenMetrics.resultContentWidth;
    resultOutcomeFactor = runtimeScreenMetrics.resultOutcomeFactor;
    championDesktopAvatar = runtimeScreenMetrics.championDesktopAvatar;
    championMobileAvatar = runtimeScreenMetrics.championMobileAvatar;
    championDesktopNameSize = runtimeScreenMetrics.championDesktopNameSize;
    championMobileNameSize = runtimeScreenMetrics.championMobileNameSize;
    championHeight = runtimeScreenMetrics.championHeight;
    championContextTitleSize = runtimeScreenMetrics.championContextTitleSize;
    rankFeaturedHeight = runtimeScreenMetrics.rankFeaturedHeight;
    rankRegularHeight = runtimeScreenMetrics.rankRegularHeight;
    rankFeaturedName = runtimeScreenMetrics.rankFeaturedName;
    rankFeaturedValue = runtimeScreenMetrics.rankFeaturedValue;
    resultsContextTitleSize = runtimeScreenMetrics.resultsContextTitleSize;
    screenBrandSize = runtimeScreenMetrics.screenBrandSize;
    screenBrandLine = runtimeScreenMetrics.screenBrandLine;
    screenBrandTracking = runtimeScreenMetrics.screenBrandTracking;
    desktopContentMinHeight = runtimeScreenMetrics.desktopContentMinHeight;
    desktop =
        MediaQuery.sizeOf(context).width >
        runtimeResponsive.mobileToDesktopWidth;
    inset = EdgeInsets.all(
      desktop ? runtimeSpacing.space32 : runtimeSpacing.space24,
    );
    brandInset = EdgeInsets.symmetric(horizontal: runtimeSpacing.space32);
    tileInset = EdgeInsets.all(
      desktop ? runtimeSpacing.space24 : runtimeSpacing.space0,
    );
    gap = desktop ? runtimeSpacing.space20 : runtimeSpacing.space24;
    small = runtimeSpacing.space16;
    zero = runtimeSpacing.space0;
    background = theme.scaffoldBackgroundColor;
    surface = theme.colorScheme.surface;
    raised = theme.colorScheme.surfaceContainerHigh;
    radius = theme.extension<AppShape>()!.surface;
    hero = theme.textTheme.displayLarge!.copyWith(
      fontSize: desktop
          ? runtimeScreenMetrics.desktopHero
          : runtimeScreenMetrics.mobileHero,
      height: runtimeScreenMetrics.heroLine,
      letterSpacing:
          (desktop
              ? runtimeScreenMetrics.desktopHero
              : runtimeScreenMetrics.mobileHero) *
          runtimeScreenMetrics.heroTracking,
    );
    accentHero = hero.copyWith(color: theme.colorScheme.primary);
    heading = theme.textTheme.headlineLarge!;
    title = theme.textTheme.titleLarge!;
    body = theme.textTheme.bodyMedium!;
    muted = body.copyWith(color: theme.colorScheme.onSurfaceVariant);
    caption = theme.textTheme.bodySmall!.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    textScaleFactor =
        MediaQuery.textScalerOf(context)
            .scale(theme.textTheme.bodyMedium!.fontSize!) /
        theme.textTheme.bodyMedium!.fontSize!;
    scaledDesktopContentMinHeight =
        runtimeScreenMetrics.desktopContentMinHeight * textScaleFactor;
    brand = theme.textTheme.headlineLarge!.copyWith(
      fontSize: runtimeScreenMetrics.screenBrandSize,
      height: runtimeScreenMetrics.screenBrandLine,
      letterSpacing:
          runtimeScreenMetrics.screenBrandSize *
          runtimeScreenMetrics.screenBrandTracking,
    );
    brandBorder = Border(
      bottom: BorderSide(
        color: theme.colorScheme.outline,
        width: theme.extension<AppBorderMetrics>()!.hairline,
      ),
    );
    accentBrand = brand.copyWith(color: theme.colorScheme.primary);
    utilityWidth = runtimeScreenMetrics.utilityWidth;
    utilityHeight = runtimeScreenMetrics.utilityHeight;
    utilityTop = runtimeScreenMetrics.utilityTop;
    utilityReserve = runtimeScreenMetrics.utilityReserve;
    utilityAction = runtimeScreenMetrics.utilityAction;
    primaryFlex = runtimeScreenMetrics.primaryFlex;
    secondaryFlex = runtimeScreenMetrics.secondaryFlex;
    brandHeight = runtimeScreenMetrics.brandHeight;
    formWidth = runtimeScreenMetrics.formWidth;
  }

  /// Минимальная высота широкого экрана с поправкой на системный масштаб текста.
  late final double scaledDesktopContentMinHeight;

  /// Отношение масштабированного размера основного текста к размеру из темы.
  late final double textScaleFactor;

  /// Нижняя граница фирменного заголовка, отделяющая его от содержимого.
  late final Border brandBorder;

  /// Выравнивание содержимого к началу поперечной оси.
  late final CrossAxisAlignment start;

  /// Выравнивание с заполнением доступной ширины или высоты поперечной оси.
  late final CrossAxisAlignment stretch;

  /// Центрирует элементы по поперечной оси.
  late final CrossAxisAlignment centerCross;

  /// Располагает элементы в центре главной оси.
  late final MainAxisAlignment centerMain;

  /// Располагает элементы у начала главной оси.
  late final MainAxisAlignment startMain;

  /// Распределяет свободное место интервалами между элементами.
  late final MainAxisAlignment spaceBetween;

  /// Центрирует дочернюю область по обоим направлениям.
  late final Alignment centerAlign;

  /// Прижимает дочернюю область к правому краю.
  late final Alignment rightAlign;

  /// Начало системы координат для верхнего левого угла.
  late final Alignment topLeft;

  /// Главная ось занимает только размер содержимого.
  late final MainAxisSize min;

  /// Главная ось занимает всё доступное пространство.
  late final MainAxisSize max;

  /// Выравнивает подпись по центру текстовой области.
  late final TextAlign centerText;

  /// Выравнивает подпись по левому краю текстовой области.
  late final TextAlign leftText;

  /// Выравнивает дочернюю область к середине нижнего края.
  late final Alignment bottomAlign;

  /// Эталонное значение для заполнения доступной ширины.
  late final double fullWidth;

  /// Ограничение ширины заголовка на главном экране.
  late final double homeTitleWidth;

  /// Высота области основного действия на главном экране.
  late final double homeActionHeight;

  /// Размер шрифта вторичных данных карточки главного экрана.
  late final double homeMetaSize;

  /// Вес ведущей области главного экрана в широкой раскладке.
  late final int homePrimaryFlex;

  /// Вес дополнительной области главного экрана в широкой раскладке.
  late final int homeSecondaryFlex;

  /// Высота строки ссылки на странице профиля.
  late final double profileLinkHeight;

  /// Размер шрифта имени на странице профиля.
  late final double profileNameSize;

  /// Предельная ширина простой формы.
  late final double simpleWidth;

  /// Внутренний отступ простой формы.
  late final double simplePadding;

  /// Вес вводного блока широкой формы.
  late final int simpleIntroFlex;

  /// Вес зоны полей широкой формы.
  late final int simpleFormFlex;

  /// Высота элемента списка настроек.
  late final double settingsHeight;

  /// Кегль крупного заголовка вторичного экрана.
  late final double secondaryHeroSize;

  /// Высота основной секции сведений о приложении.
  late final double aboutHeight;

  /// Высота блока с версией приложения.
  late final double aboutVersionHeight;

  /// Высота секции правил на экране сведений.
  late final double aboutRulesHeight;

  /// Число колонок для широкой карточной сетки.
  late final int gridColumns;

  /// Число колонок при размещении карточек вертикальным списком.
  late final int stackColumns;

  /// Высота выделенной области на экране истории.
  late final double historyFeatureHeight;

  /// Высота обычной записи истории.
  late final double historyCardHeight;

  /// Высота акцентной записи истории.
  late final double historyProminentHeight;

  /// Вес широкой из двух соседних панелей.
  late final int widePaneFlex;

  /// Вес узкой из двух соседних панелей.
  late final int narrowPaneFlex;

  /// Высота блока контекста на экране состава.
  late final double rosterContextHeight;

  /// Ограничение ширины модальной панели.
  late final double modalSheetWidth;

  /// Отступ модальной панели от границы видимой области.
  late final double modalViewportInset;

  /// Минимальная высота модальной панели в узкой раскладке.
  late final double modalMobileMinHeight;

  /// Размер шрифта имени участника в широком режиме матча.
  late final double matchDesktopNameSize;

  /// Множитель размера текста имени в узком режиме матча.
  late final double matchMobileNameFactor;

  /// Размер изображения участника матча в широкой раскладке.
  late final double matchDesktopAvatar;

  /// Размер изображения участника матча в узкой раскладке.
  late final double matchMobileAvatar;

  /// Шаг точек фоновой сетки карты матчей.
  late final double bracketGrid;

  /// Радиус точки фоновой сетки.
  late final double bracketDot;

  /// Толщина линий соединений матчей.
  late final double bracketStroke;

  /// Нижний предел масштаба карты сетки.
  late final double bracketScaleMin;

  /// Верхний предел масштаба карты сетки.
  late final double bracketScaleMax;

  /// Шаг изменения масштаба кнопками управления картой.
  late final double bracketScaleStep;

  /// Половина ширины узла сетки для привязки соединений.
  late final double bracketNodeHalf;

  /// Половина высоты узла сетки для привязки соединений.
  late final double bracketNodeHalfHeight;

  /// Размер аватара в широкой раскладке формы результата.
  late final double resultDesktopAvatar;

  /// Предельная ширина содержимого результата матча.
  late final double resultContentWidth;

  /// Множитель размера акцентной подписи исхода матча.
  late final double resultOutcomeFactor;

  /// Размер аватара чемпиона в широкой раскладке.
  late final double championDesktopAvatar;

  /// Размер аватара чемпиона в узкой раскладке.
  late final double championMobileAvatar;

  /// Размер шрифта имени чемпиона на широком экране.
  late final double championDesktopNameSize;

  /// Размер шрифта имени чемпиона на узком экране.
  late final double championMobileNameSize;

  /// Высота основной области представления чемпиона.
  late final double championHeight;

  /// Размер шрифта названия турнира рядом с чемпионом.
  late final double championContextTitleSize;

  /// Минимальная высота строки выделенной позиции рейтинга.
  late final double rankFeaturedHeight;

  /// Минимальная высота обычной позиции рейтинга.
  late final double rankRegularHeight;

  /// Размер шрифта имени в выделенной строке рейтинга.
  late final double rankFeaturedName;

  /// Размер шрифта значения в выделенной строке рейтинга.
  late final double rankFeaturedValue;

  /// Размер шрифта названия турнира на экране итогов.
  late final double resultsContextTitleSize;

  /// Размер шрифта фирменного заголовка.
  late final double screenBrandSize;

  /// Относительная высота строки фирменного заголовка.
  late final double screenBrandLine;

  /// Коэффициент межбуквенного интервала фирменного заголовка.
  late final double screenBrandTracking;

  /// Базовая минимальная высота содержимого в широкой раскладке.
  late final double desktopContentMinHeight;

  /// Признак широкой раскладки, вычисленный по ширине окна.
  late final bool desktop;

  /// Адаптивные поля экрана вокруг его содержимого.
  late final EdgeInsets inset;

  /// Адаптивные внутренние отступы экранной карточки.
  late final EdgeInsets tileInset;

  /// Горизонтальные поля фирменного заголовка.
  late final EdgeInsets brandInset;

  /// Предельная ширина вспомогательной панели.
  late final double utilityWidth;

  /// Минимальная высота вспомогательной панели.
  late final double utilityHeight;

  /// Верхний отступ вспомогательной панели.
  late final double utilityTop;

  /// Зарезервированная область рядом с вспомогательной панелью.
  late final double utilityReserve;

  /// Размер области действия во вспомогательной панели.
  late final double utilityAction;

  /// Основной интервал между соседними элементами композиции.
  late final double gap;

  /// Уменьшенный интервал для соседних элементов экрана.
  late final double small;

  /// Нулевой токен для оси без отступа или смещения.
  late final double zero;

  /// Высота зоны фирменного заголовка.
  late final double brandHeight;

  /// Предельная ширина формы в раскладке экрана.
  late final double formWidth;

  /// Цвет фона основной поверхности.
  late final Color background;

  /// Цвет поверхности обычной карточки экрана.
  late final Color surface;

  /// Цвет фона приподнятой карточки.
  late final Color raised;

  /// Скругление углов поверхности.
  late final BorderRadius radius;

  /// Адаптивный стиль самого крупного заголовка экрана.
  late final TextStyle hero;

  /// Крупный заголовок с основным акцентным цветом темы.
  late final TextStyle accentHero;

  /// Стиль заголовка раздела экрана.
  late final TextStyle heading;

  /// Стиль заголовков вложенных карточек.
  late final TextStyle title;

  /// Стиль основного текста экрана.
  late final TextStyle body;

  /// Стиль вторичного текста с приглушённым цветом.
  late final TextStyle muted;

  /// Стиль компактных подписей и метаданных экрана.
  late final TextStyle caption;

  /// Стиль текста фирменного заголовка.
  late final TextStyle brand;

  /// Стиль акцентной части фирменного заголовка.
  late final TextStyle accentBrand;

  /// Вес основной панели в широкой раскладке.
  late final int primaryFlex;

  /// Вес дополнительной панели в широкой раскладке.
  late final int secondaryFlex;
}
