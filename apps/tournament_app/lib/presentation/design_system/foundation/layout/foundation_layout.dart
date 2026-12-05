import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

/// Оформление и геометрия каталога фундаментальных токенов.
class FoundationLayout extends ThemeExtension<FoundationLayout> {
  /// Создаёт набор с явно переданными параметрами для установки в теме.
  const FoundationLayout({
    required this.pagePadding,
    required this.tilePadding,
    required this.smallGap,
    required this.gap,
    required this.sectionGap,
    required this.tileWidth,
    required this.colorTileHeight,
    required this.swatchSize,
    required this.borderWidth,
    required this.cornerRadius,
    required this.swatchRadius,
    required this.fullWidth,
    required this.textAlignment,
    required this.centered,
  });

  /// Внутренний отступ для страницы.
  final EdgeInsets pagePadding;

  /// Внутренний отступ для плитки.
  final EdgeInsets tilePadding;

  /// Отступ между элементами малого варианта.
  final double smallGap;

  /// Промежуток между соседними элементами раскладки.
  final double gap;

  /// Отступ между элементами раздела.
  final double sectionGap;

  /// Ширина плитки в логических пикселях.
  final double tileWidth;

  /// Высота плитки с образцом цвета в логических пикселях.
  final double colorTileHeight;

  /// Размер образца цвета для компоновки и отображения.
  final double swatchSize;

  /// Ширина обводки в логических пикселях.
  final double borderWidth;

  /// Радиус скругления для угла.
  final BorderRadius cornerRadius;

  /// Радиус скругления для образца цвета.
  final BorderRadius swatchRadius;

  /// Ширина области, занимающей всё выделенное место в каталоге.
  final double fullWidth;

  /// Выравнивание для содержимого текста.
  final CrossAxisAlignment textAlignment;

  /// Центрирование образцов внутри их области.
  final MainAxisAlignment centered;
  @override
  FoundationLayout copyWith({
    EdgeInsets? pagePadding,
    EdgeInsets? tilePadding,
    double? smallGap,
    double? gap,
    double? sectionGap,
    double? tileWidth,
    double? colorTileHeight,
    double? swatchSize,
    double? borderWidth,
    BorderRadius? cornerRadius,
    BorderRadius? swatchRadius,
    double? fullWidth,
    CrossAxisAlignment? textAlignment,
    MainAxisAlignment? centered,
  }) => FoundationLayout(
    pagePadding: pagePadding ?? this.pagePadding,
    tilePadding: tilePadding ?? this.tilePadding,
    smallGap: smallGap ?? this.smallGap,
    gap: gap ?? this.gap,
    sectionGap: sectionGap ?? this.sectionGap,
    tileWidth: tileWidth ?? this.tileWidth,
    colorTileHeight: colorTileHeight ?? this.colorTileHeight,
    swatchSize: swatchSize ?? this.swatchSize,
    borderWidth: borderWidth ?? this.borderWidth,
    cornerRadius: cornerRadius ?? this.cornerRadius,
    swatchRadius: swatchRadius ?? this.swatchRadius,
    fullWidth: fullWidth ?? this.fullWidth,
    textAlignment: textAlignment ?? this.textAlignment,
    centered: centered ?? this.centered,
  );
  @override
  FoundationLayout lerp(
    covariant FoundationLayout? other,
    double interpolationAmount,
  ) {
    if (other == null) return this;
    return FoundationLayout(
      pagePadding: EdgeInsets.lerp(
        pagePadding,
        other.pagePadding,
        interpolationAmount,
      )!,
      tilePadding: EdgeInsets.lerp(
        tilePadding,
        other.tilePadding,
        interpolationAmount,
      )!,
      smallGap: smallGap == other.smallGap
          ? smallGap
          : lerpDouble(smallGap, other.smallGap, interpolationAmount)!,
      gap: gap == other.gap
          ? gap
          : lerpDouble(gap, other.gap, interpolationAmount)!,
      sectionGap: sectionGap == other.sectionGap
          ? sectionGap
          : lerpDouble(sectionGap, other.sectionGap, interpolationAmount)!,
      tileWidth: tileWidth == other.tileWidth
          ? tileWidth
          : lerpDouble(tileWidth, other.tileWidth, interpolationAmount)!,
      colorTileHeight: colorTileHeight == other.colorTileHeight
          ? colorTileHeight
          : lerpDouble(
              colorTileHeight,
              other.colorTileHeight,
              interpolationAmount,
            )!,
      swatchSize: swatchSize == other.swatchSize
          ? swatchSize
          : lerpDouble(swatchSize, other.swatchSize, interpolationAmount)!,
      borderWidth: borderWidth == other.borderWidth
          ? borderWidth
          : lerpDouble(borderWidth, other.borderWidth, interpolationAmount)!,
      cornerRadius: BorderRadius.lerp(
        cornerRadius,
        other.cornerRadius,
        interpolationAmount,
      )!,
      swatchRadius: BorderRadius.lerp(
        swatchRadius,
        other.swatchRadius,
        interpolationAmount,
      )!,
      fullWidth: fullWidth == other.fullWidth
          ? fullWidth
          : lerpDouble(fullWidth, other.fullWidth, interpolationAmount)!,
      textAlignment: interpolationAmount < 0.5
          ? textAlignment
          : other.textAlignment,
      centered: interpolationAmount < 0.5 ? centered : other.centered,
    );
  }
}
