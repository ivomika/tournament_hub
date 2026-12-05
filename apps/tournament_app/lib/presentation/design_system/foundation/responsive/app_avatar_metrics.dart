import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

/// Геометрия аватаров и инициалы для разных размеров.
class AppAvatarMetrics extends ThemeExtension<AppAvatarMetrics> {
  /// Создаёт набор с явно переданными параметрами для установки в теме.
  const AppAvatarMetrics({
    required this.contentAlignment,
    required this.leadingDistribution,
    required this.avatarFont28,
    required this.avatarFont40,
    required this.avatarFont48,
    required this.avatarFont64,
    required this.avatarFont96,
    required this.avatarFont112,
    required this.avatarFont128,
    required this.avatarRadius28,
    required this.avatarRadius40,
    required this.avatarRadius48,
    required this.avatarRadius64,
    required this.avatarRadius96,
    required this.avatarRadius112,
    required this.avatarRadius128,
    required this.avatarLineHeight,
    required this.avatarTracking,
  });

  /// Распределение дополнительной высоты строки вокруг глифов.
  final TextLeadingDistribution leadingDistribution;

  /// Выравнивание для содержимого контента.
  final Alignment contentAlignment;

  /// Размер инициалов аватара размером 28 логических пикселей.
  final double avatarFont28;

  /// Размер инициалов аватара размером 40 логических пикселей.
  final double avatarFont40;

  /// Размер инициалов аватара размером 48 логических пикселей.
  final double avatarFont48;

  /// Размер инициалов аватара размером 64 логических пикселей.
  final double avatarFont64;

  /// Размер инициалов аватара размером 96 логических пикселей.
  final double avatarFont96;

  /// Размер инициалов аватара размером 112 логических пикселей.
  final double avatarFont112;

  /// Размер инициалов аватара размером 128 логических пикселей.
  final double avatarFont128;

  /// Радиус углов аватара размером 28 логических пикселей.
  final double avatarRadius28;

  /// Радиус углов аватара размером 40 логических пикселей.
  final double avatarRadius40;

  /// Радиус углов аватара размером 48 логических пикселей.
  final double avatarRadius48;

  /// Радиус углов аватара размером 64 логических пикселей.
  final double avatarRadius64;

  /// Радиус углов аватара размером 96 логических пикселей.
  final double avatarRadius96;

  /// Радиус углов аватара размером 112 логических пикселей.
  final double avatarRadius112;

  /// Радиус углов аватара размером 128 логических пикселей.
  final double avatarRadius128;

  /// Множитель высоты строки с инициалами.
  final double avatarLineHeight;

  /// Межбуквенный интервал инициалов в аватаре.
  final double avatarTracking;
  @override
  AppAvatarMetrics copyWith({
    TextLeadingDistribution? leadingDistribution,
    Alignment? contentAlignment,
    double? avatarFont28,
    double? avatarFont40,
    double? avatarFont48,
    double? avatarFont64,
    double? avatarFont96,
    double? avatarFont112,
    double? avatarFont128,
    double? avatarRadius28,
    double? avatarRadius40,
    double? avatarRadius48,
    double? avatarRadius64,
    double? avatarRadius96,
    double? avatarRadius112,
    double? avatarRadius128,
    double? avatarLineHeight,
    double? avatarTracking,
  }) => AppAvatarMetrics(
    leadingDistribution: leadingDistribution ?? this.leadingDistribution,
    contentAlignment: contentAlignment ?? this.contentAlignment,
    avatarFont28: avatarFont28 ?? this.avatarFont28,
    avatarFont40: avatarFont40 ?? this.avatarFont40,
    avatarFont48: avatarFont48 ?? this.avatarFont48,
    avatarFont64: avatarFont64 ?? this.avatarFont64,
    avatarFont96: avatarFont96 ?? this.avatarFont96,
    avatarFont112: avatarFont112 ?? this.avatarFont112,
    avatarFont128: avatarFont128 ?? this.avatarFont128,
    avatarRadius28: avatarRadius28 ?? this.avatarRadius28,
    avatarRadius40: avatarRadius40 ?? this.avatarRadius40,
    avatarRadius48: avatarRadius48 ?? this.avatarRadius48,
    avatarRadius64: avatarRadius64 ?? this.avatarRadius64,
    avatarRadius96: avatarRadius96 ?? this.avatarRadius96,
    avatarRadius112: avatarRadius112 ?? this.avatarRadius112,
    avatarRadius128: avatarRadius128 ?? this.avatarRadius128,
    avatarLineHeight: avatarLineHeight ?? this.avatarLineHeight,
    avatarTracking: avatarTracking ?? this.avatarTracking,
  );
  @override
  AppAvatarMetrics lerp(
    covariant AppAvatarMetrics? other,
    double interpolationAmount,
  ) {
    if (other == null) return this;
    return AppAvatarMetrics(
      leadingDistribution: interpolationAmount < 0.5
          ? leadingDistribution
          : other.leadingDistribution,
      contentAlignment: Alignment.lerp(
        contentAlignment,
        other.contentAlignment,
        interpolationAmount,
      )!,
      avatarFont28: lerpDouble(
        avatarFont28,
        other.avatarFont28,
        interpolationAmount,
      )!,
      avatarFont40: lerpDouble(
        avatarFont40,
        other.avatarFont40,
        interpolationAmount,
      )!,
      avatarFont48: lerpDouble(
        avatarFont48,
        other.avatarFont48,
        interpolationAmount,
      )!,
      avatarFont64: lerpDouble(
        avatarFont64,
        other.avatarFont64,
        interpolationAmount,
      )!,
      avatarFont96: lerpDouble(
        avatarFont96,
        other.avatarFont96,
        interpolationAmount,
      )!,
      avatarFont112: lerpDouble(
        avatarFont112,
        other.avatarFont112,
        interpolationAmount,
      )!,
      avatarFont128: lerpDouble(
        avatarFont128,
        other.avatarFont128,
        interpolationAmount,
      )!,
      avatarRadius28: lerpDouble(
        avatarRadius28,
        other.avatarRadius28,
        interpolationAmount,
      )!,
      avatarRadius40: lerpDouble(
        avatarRadius40,
        other.avatarRadius40,
        interpolationAmount,
      )!,
      avatarRadius48: lerpDouble(
        avatarRadius48,
        other.avatarRadius48,
        interpolationAmount,
      )!,
      avatarRadius64: lerpDouble(
        avatarRadius64,
        other.avatarRadius64,
        interpolationAmount,
      )!,
      avatarRadius96: lerpDouble(
        avatarRadius96,
        other.avatarRadius96,
        interpolationAmount,
      )!,
      avatarRadius112: lerpDouble(
        avatarRadius112,
        other.avatarRadius112,
        interpolationAmount,
      )!,
      avatarRadius128: lerpDouble(
        avatarRadius128,
        other.avatarRadius128,
        interpolationAmount,
      )!,
      avatarLineHeight: lerpDouble(
        avatarLineHeight,
        other.avatarLineHeight,
        interpolationAmount,
      )!,
      avatarTracking: lerpDouble(
        avatarTracking,
        other.avatarTracking,
        interpolationAmount,
      )!,
    );
  }
}
