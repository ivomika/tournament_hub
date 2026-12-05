import 'package:flutter/material.dart';

/// Размеры интерактивных элементов и расстояния внутри них.
class AppControlMetrics extends ThemeExtension<AppControlMetrics> {
  /// Создаёт набор с явно переданными параметрами для установки в теме.
  const AppControlMetrics({
    required this.half,
    required this.regularWeight,
    required this.regularVariations,
    required this.regularLine,
    required this.spaceBetween,
    required this.center,
    required this.centerCross,
    required this.topLeft,
    required this.zero,
    required this.transparent,
    required this.removeWidth,
    required this.removeHeight,
    required this.removeIconExtent,
  });

  /// Доля размера, соответствующая половине доступной области.
  final double half;

  /// Вес шрифта для обычного варианта.
  final FontWeight regularWeight;

  /// Настройки осей вариативного шрифта для обычного начертания.
  final List<FontVariation> regularVariations;

  /// Множитель высоты строки для обычного варианта.
  final double regularLine;

  /// Распределяет свободное место между элементами без крайних отступов.
  final MainAxisAlignment spaceBetween;

  /// Размещение по центру доступной области.
  final MainAxisAlignment center;

  /// Центрирует дочерние элементы по поперечной оси.
  final CrossAxisAlignment centerCross;

  /// Привязка к верхнему левому углу области.
  final Alignment topLeft;

  /// Нулевая геометрия для варианта без зазора или смещения.
  final double zero;

  /// Полностью прозрачный цвет для слоя без заливки.
  final Color transparent;

  /// Ширина удаления в логических пикселях.
  final double removeWidth;

  /// Высота удаления в логических пикселях.
  final double removeHeight;

  /// Размер области иконки удаления в логических пикселях.
  final double removeIconExtent;
  @override
  AppControlMetrics copyWith({
    double? half,
    FontWeight? regularWeight,
    List<FontVariation>? regularVariations,
    double? regularLine,
    MainAxisAlignment? spaceBetween,
    MainAxisAlignment? center,
    CrossAxisAlignment? centerCross,
    Alignment? topLeft,
    double? zero,
    Color? transparent,
    double? removeWidth,
    double? removeHeight,
    double? removeIconExtent,
  }) => AppControlMetrics(
    half: half ?? this.half,
    regularWeight: regularWeight ?? this.regularWeight,
    regularVariations: regularVariations ?? this.regularVariations,
    regularLine: regularLine ?? this.regularLine,
    spaceBetween: spaceBetween ?? this.spaceBetween,
    center: center ?? this.center,
    centerCross: centerCross ?? this.centerCross,
    topLeft: topLeft ?? this.topLeft,
    zero: zero ?? this.zero,
    transparent: transparent ?? this.transparent,
    removeWidth: removeWidth ?? this.removeWidth,
    removeHeight: removeHeight ?? this.removeHeight,
    removeIconExtent: removeIconExtent ?? this.removeIconExtent,
  );
  @override
  AppControlMetrics lerp(
    covariant AppControlMetrics? other,
    double interpolationAmount,
  ) {
    if (other == null) return this;
    return AppControlMetrics(
      half: half + (other.half - half) * interpolationAmount,
      regularWeight: interpolationAmount < 0.5
          ? regularWeight
          : other.regularWeight,
      regularVariations: interpolationAmount < 0.5
          ? regularVariations
          : other.regularVariations,
      regularLine:
          regularLine + (other.regularLine - regularLine) * interpolationAmount,
      spaceBetween: interpolationAmount < 0.5
          ? spaceBetween
          : other.spaceBetween,
      center: interpolationAmount < 0.5 ? center : other.center,
      centerCross: interpolationAmount < 0.5 ? centerCross : other.centerCross,
      topLeft: interpolationAmount < 0.5 ? topLeft : other.topLeft,
      zero: zero + (other.zero - zero) * interpolationAmount,
      transparent: interpolationAmount < 0.5 ? transparent : other.transparent,
      removeWidth:
          removeWidth + (other.removeWidth - removeWidth) * interpolationAmount,
      removeHeight:
          removeHeight +
          (other.removeHeight - removeHeight) * interpolationAmount,
      removeIconExtent:
          removeIconExtent +
          (other.removeIconExtent - removeIconExtent) * interpolationAmount,
    );
  }
}
