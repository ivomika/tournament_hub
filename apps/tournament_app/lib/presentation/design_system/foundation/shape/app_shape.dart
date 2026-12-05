import 'package:flutter/material.dart';

/// Радиусы общих поверхностей и интерактивных компонентов.
class AppShape extends ThemeExtension<AppShape> {
  /// Создаёт набор с явно переданными параметрами для установки в теме.
  const AppShape({
    required this.control,
    required this.nested,
    required this.desktopSurface,
    required this.avatarTile,
    required this.surface,
    required this.panel,
    required this.pill,
    required this.sheet,
  });

  /// Радиус краёв интерактивного элемента.
  final BorderRadius control;

  /// Скругление для контейнера внутри другой поверхности.
  final BorderRadius nested;

  /// Радиус края поверхности в широкой раскладке.
  final BorderRadius desktopSurface;

  /// Скругление плитки с аватаром.
  final BorderRadius avatarTile;

  /// Фон контейнера поверх основного фона экрана.
  final BorderRadius surface;

  /// Скругление углов панели.
  final BorderRadius panel;

  /// Скругление капсулы до визуально круглых краёв.
  final BorderRadius pill;

  /// Оформление нижней панели, которая перекрывает основное содержимое.
  final BorderRadius sheet;
  @override
  AppShape copyWith({
    BorderRadius? control,
    BorderRadius? nested,
    BorderRadius? desktopSurface,
    BorderRadius? avatarTile,
    BorderRadius? surface,
    BorderRadius? panel,
    BorderRadius? pill,
    BorderRadius? sheet,
  }) => AppShape(
    control: control ?? this.control,
    nested: nested ?? this.nested,
    desktopSurface: desktopSurface ?? this.desktopSurface,
    avatarTile: avatarTile ?? this.avatarTile,
    surface: surface ?? this.surface,
    panel: panel ?? this.panel,
    pill: pill ?? this.pill,
    sheet: sheet ?? this.sheet,
  );
  @override
  AppShape lerp(covariant AppShape? other, double interpolationAmount) {
    if (other == null) return this;
    return AppShape(
      control: BorderRadius.lerp(control, other.control, interpolationAmount)!,
      nested: BorderRadius.lerp(nested, other.nested, interpolationAmount)!,
      desktopSurface: BorderRadius.lerp(
        desktopSurface,
        other.desktopSurface,
        interpolationAmount,
      )!,
      avatarTile: BorderRadius.lerp(
        avatarTile,
        other.avatarTile,
        interpolationAmount,
      )!,
      surface: BorderRadius.lerp(surface, other.surface, interpolationAmount)!,
      panel: BorderRadius.lerp(panel, other.panel, interpolationAmount)!,
      pill: BorderRadius.lerp(pill, other.pill, interpolationAmount)!,
      sheet: BorderRadius.lerp(sheet, other.sheet, interpolationAmount)!,
    );
  }
}
