import 'package:flutter/material.dart';

/// Ширина панели выбора и оформление её элементов.
class AppSelectMetrics extends ThemeExtension<AppSelectMetrics> {
  /// Создаёт набор с явно переданными параметрами для установки в теме.
  const AppSelectMetrics({
    required this.chevronTurns,
    required this.sheetMaxWidth,
    required this.closeExtent,
    required this.handleWidth,
    required this.handleHeight,
    required this.sheetBottom,
    required this.sheetTitleSize,
    required this.sheetTitleLine,
    required this.desktopLine,
    required this.optionWeight,
    required this.selectedWeight,
  });

  /// Поворот стрелки в долях полного оборота.
  final int chevronTurns;

  /// Ширина верхней границы нижней панели в логических пикселях.
  final double sheetMaxWidth;

  /// Размер области закрытия в логических пикселях.
  final double closeExtent;

  /// Ширина ручки в логических пикселях.
  final double handleWidth;

  /// Высота ручки в логических пикселях.
  final double handleHeight;

  /// Внутренний отступ у нижней кромки панели выбора.
  final double sheetBottom;

  /// Размер заголовка нижней панели для компоновки и отображения.
  final double sheetTitleSize;

  /// Множитель высоты строки для заголовка нижней панели.
  final double sheetTitleLine;

  /// Множитель высоты строки для широкого режима.
  final double desktopLine;

  /// Вес шрифта для варианта выбора.
  final FontWeight optionWeight;

  /// Вес шрифта для выбранного варианта.
  final FontWeight selectedWeight;
  @override
  AppSelectMetrics copyWith({
    int? chevronTurns,
    double? sheetMaxWidth,
    double? closeExtent,
    double? handleWidth,
    double? handleHeight,
    double? sheetBottom,
    double? sheetTitleSize,
    double? sheetTitleLine,
    double? desktopLine,
    FontWeight? optionWeight,
    FontWeight? selectedWeight,
  }) => AppSelectMetrics(
    chevronTurns: chevronTurns ?? this.chevronTurns,
    sheetMaxWidth: sheetMaxWidth ?? this.sheetMaxWidth,
    closeExtent: closeExtent ?? this.closeExtent,
    handleWidth: handleWidth ?? this.handleWidth,
    handleHeight: handleHeight ?? this.handleHeight,
    sheetBottom: sheetBottom ?? this.sheetBottom,
    sheetTitleSize: sheetTitleSize ?? this.sheetTitleSize,
    sheetTitleLine: sheetTitleLine ?? this.sheetTitleLine,
    desktopLine: desktopLine ?? this.desktopLine,
    optionWeight: optionWeight ?? this.optionWeight,
    selectedWeight: selectedWeight ?? this.selectedWeight,
  );
  @override
  AppSelectMetrics lerp(
    covariant AppSelectMetrics? other,
    double interpolationAmount,
  ) {
    if (other == null) return this;
    return AppSelectMetrics(
      chevronTurns: interpolationAmount < .5
          ? chevronTurns
          : other.chevronTurns,
      sheetMaxWidth:
          sheetMaxWidth +
          (other.sheetMaxWidth - sheetMaxWidth) * interpolationAmount,
      closeExtent:
          closeExtent + (other.closeExtent - closeExtent) * interpolationAmount,
      handleWidth:
          handleWidth + (other.handleWidth - handleWidth) * interpolationAmount,
      handleHeight:
          handleHeight +
          (other.handleHeight - handleHeight) * interpolationAmount,
      sheetBottom:
          sheetBottom + (other.sheetBottom - sheetBottom) * interpolationAmount,
      sheetTitleSize:
          sheetTitleSize +
          (other.sheetTitleSize - sheetTitleSize) * interpolationAmount,
      sheetTitleLine:
          sheetTitleLine +
          (other.sheetTitleLine - sheetTitleLine) * interpolationAmount,
      desktopLine:
          desktopLine + (other.desktopLine - desktopLine) * interpolationAmount,
      optionWeight: interpolationAmount < .5
          ? optionWeight
          : other.optionWeight,
      selectedWeight: interpolationAmount < .5
          ? selectedWeight
          : other.selectedWeight,
    );
  }
}
