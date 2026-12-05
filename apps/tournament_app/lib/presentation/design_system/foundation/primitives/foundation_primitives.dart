import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/primitives/color_primitives.dart';

/// Базовые значения геометрии, движения и теней для сборки ThemeData.
abstract final class FoundationPrimitives {
  /// Высота полосы образца в логических пикселях.
  static const sampleBarHeight = 12.0;

  /// Радиус скругления для полосы образца.
  static const sampleBarRadius = BorderRadius.all(Radius.circular(2));

  /// Размер области формы образца в логических пикселях.
  static const sampleShapeExtent = 72.0;

  /// Размер шрифта для образца.
  static const sampleFontSize = 12.0;

  /// Размещение по центру доступной области.
  static const sampleCenter = Alignment.center;

  /// Выравнивание для содержимого содержимого аватара.
  static const avatarContentAlignment = Alignment.center;

  /// Распределение свободной высоты строки с инициалами вокруг глифов.
  static const avatarLeadingDistribution = TextLeadingDistribution.even;

  /// Радиус краёв интерактивного элемента.
  static const shapeControl = BorderRadius.all(Radius.circular(8));

  /// Скругление для контейнера внутри другой поверхности.
  static const shapeNested = BorderRadius.all(Radius.circular(16));

  /// Радиус края поверхности в широкой раскладке.
  static const shapeDesktopSurface = BorderRadius.all(Radius.circular(20));

  /// Скругление плитки с аватаром.
  static const shapeAvatarTile = BorderRadius.all(Radius.circular(22));

  /// Скругление внешней поверхности.
  static const shapeSurface = BorderRadius.all(Radius.circular(24));

  /// Скругление углов панели.
  static const shapePanel = BorderRadius.all(Radius.circular(32));

  /// Скругление капсулы до визуально круглых краёв.
  static const shapePill = BorderRadius.all(Radius.circular(999));

  /// Оформление нижней панели, которая перекрывает основное содержимое.
  static const shapeSheet = BorderRadius.vertical(top: Radius.circular(24));

  /// Длительность появления элемента.
  static const motionReveal = Duration(milliseconds: 160);

  /// Длительность перехода в режиме уменьшенного движения.
  static const motionReduced = Duration.zero;

  /// Кривая изменения значения во времени.
  static const motionCurve = Curves.ease;

  /// Параметры тени плавающего элемента.
  static const elevationFloating = BoxShadow(
    color: ColorPrimitives.floatingShadow,
    offset: Offset(0, 8),
    blurRadius: 24,
  );

  /// Параметры тени нижней панели.
  static const elevationSheet = BoxShadow(
    color: ColorPrimitives.sheetShadow,
    offset: Offset(0, -16),
    blurRadius: 48,
  );

  /// Параметры тени диалога над фоном.
  static const elevationDialog = BoxShadow(
    color: ColorPrimitives.dialogShadow,
    offset: Offset(0, 24),
    blurRadius: 80,
  );

  /// Внутренний отступ для страницы в каталоге токенов.
  static const layoutPagePadding = EdgeInsets.all(24);

  /// Внутренний отступ для плитки в каталоге токенов.
  static const layoutTilePadding = EdgeInsets.all(20);

  /// Отступ между элементами малого варианта в каталоге токенов.
  static const layoutSmallGap = 8.0;

  /// Отступ между элементами раскладки.
  static const layoutGap = 16.0;

  /// Отступ между элементами раздела в каталоге токенов.
  static const layoutSectionGap = 32.0;

  /// Ширина плитки в каталоге токенов в логических пикселях.
  static const layoutTileWidth = 320.0;

  /// Высота плитки с образцом цвета в каталоге токенов в логических пикселях.
  static const layoutColorTileHeight = 136.0;

  /// Размер образца цвета в каталоге токенов для компоновки и отображения.
  static const layoutSwatchSize = 44.0;

  /// Ширина обводки в каталоге токенов в логических пикселях.
  static const layoutBorderWidth = 1.0;

  /// Радиус скругления для угла в каталоге токенов.
  static const layoutCornerRadius = BorderRadius.all(Radius.circular(16));

  /// Радиус скругления для образца цвета в каталоге токенов.
  static const layoutSwatchRadius = BorderRadius.all(Radius.circular(10));

  /// Ширина раскладки на всю доступную ширину в логических пикселях.
  static const layoutFullWidth = double.infinity;

  /// Выравнивание для содержимого текста в каталоге токенов.
  static const layoutTextAlignment = CrossAxisAlignment.start;

  /// Центрирование образцов внутри их области.
  static const layoutCentered = MainAxisAlignment.center;
}
