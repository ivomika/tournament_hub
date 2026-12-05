import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

/// Границы адаптивной раскладки и размеры интерактивных элементов.
class AppResponsive extends ThemeExtension<AppResponsive> {
  /// Создаёт набор с явно переданными параметрами для установки в теме.
  const AppResponsive({
    required this.mobileToDesktopWidth,
    required this.compactDesktopWidth,
    required this.wideCompositionWidth,
    required this.compactControlHeight,
    required this.touchControlHeight,
    required this.avatarExtraSmall,
    required this.avatarSmall,
    required this.avatarMedium,
    required this.avatarLarge,
    required this.avatarProfile,
    required this.avatarPortrait,
    required this.avatarHero,
  });

  /// Ширина перехода из мобильной раскладки в широкую в логических пикселях.
  final double mobileToDesktopWidth;

  /// Ширина широкого режима в плотной раскладке в логических пикселях.
  final double compactDesktopWidth;

  /// Ширина широкой раскладки в логических пикселях.
  final double wideCompositionWidth;

  /// Высота элемента управления в плотной раскладке в логических пикселях.
  final double compactControlHeight;

  /// Высота элемента управления в сенсорной раскладке в логических пикселях.
  final double touchControlHeight;

  /// Размер аватара для плотного контента с минимумом места.
  final double avatarExtraSmall;

  /// Размер аватара для плотных строк списка.
  final double avatarSmall;

  /// Размер аватара для обычной строки участника.
  final double avatarMedium;

  /// Размер аватара для выделенного участника в карточке.
  final double avatarLarge;

  /// Размер аватара для главной области профиля.
  final double avatarProfile;

  /// Размер аватара для отдельного портрета персонажа.
  final double avatarPortrait;

  /// Размер аватара для крупного акцента композиции.
  final double avatarHero;
  @override
  AppResponsive copyWith({
    double? mobileToDesktopWidth,
    double? compactDesktopWidth,
    double? wideCompositionWidth,
    double? compactControlHeight,
    double? touchControlHeight,
    double? avatarExtraSmall,
    double? avatarSmall,
    double? avatarMedium,
    double? avatarLarge,
    double? avatarProfile,
    double? avatarPortrait,
    double? avatarHero,
  }) => AppResponsive(
    mobileToDesktopWidth: mobileToDesktopWidth ?? this.mobileToDesktopWidth,
    compactDesktopWidth: compactDesktopWidth ?? this.compactDesktopWidth,
    wideCompositionWidth: wideCompositionWidth ?? this.wideCompositionWidth,
    compactControlHeight: compactControlHeight ?? this.compactControlHeight,
    touchControlHeight: touchControlHeight ?? this.touchControlHeight,
    avatarExtraSmall: avatarExtraSmall ?? this.avatarExtraSmall,
    avatarSmall: avatarSmall ?? this.avatarSmall,
    avatarMedium: avatarMedium ?? this.avatarMedium,
    avatarLarge: avatarLarge ?? this.avatarLarge,
    avatarProfile: avatarProfile ?? this.avatarProfile,
    avatarPortrait: avatarPortrait ?? this.avatarPortrait,
    avatarHero: avatarHero ?? this.avatarHero,
  );
  @override
  AppResponsive lerp(
    covariant AppResponsive? other,
    double interpolationAmount,
  ) {
    if (other == null) return this;
    return AppResponsive(
      mobileToDesktopWidth: lerpDouble(
        mobileToDesktopWidth,
        other.mobileToDesktopWidth,
        interpolationAmount,
      )!,
      compactDesktopWidth: lerpDouble(
        compactDesktopWidth,
        other.compactDesktopWidth,
        interpolationAmount,
      )!,
      wideCompositionWidth: lerpDouble(
        wideCompositionWidth,
        other.wideCompositionWidth,
        interpolationAmount,
      )!,
      compactControlHeight: lerpDouble(
        compactControlHeight,
        other.compactControlHeight,
        interpolationAmount,
      )!,
      touchControlHeight: lerpDouble(
        touchControlHeight,
        other.touchControlHeight,
        interpolationAmount,
      )!,
      avatarExtraSmall: lerpDouble(
        avatarExtraSmall,
        other.avatarExtraSmall,
        interpolationAmount,
      )!,
      avatarSmall: lerpDouble(
        avatarSmall,
        other.avatarSmall,
        interpolationAmount,
      )!,
      avatarMedium: lerpDouble(
        avatarMedium,
        other.avatarMedium,
        interpolationAmount,
      )!,
      avatarLarge: lerpDouble(
        avatarLarge,
        other.avatarLarge,
        interpolationAmount,
      )!,
      avatarProfile: lerpDouble(
        avatarProfile,
        other.avatarProfile,
        interpolationAmount,
      )!,
      avatarPortrait: lerpDouble(
        avatarPortrait,
        other.avatarPortrait,
        interpolationAmount,
      )!,
      avatarHero: lerpDouble(
        avatarHero,
        other.avatarHero,
        interpolationAmount,
      )!,
    );
  }
}
