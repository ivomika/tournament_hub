import 'package:flutter/material.dart';

/// Тени для наложенных поверхностей с разной высотой.
class AppElevation extends ThemeExtension<AppElevation> {
  /// Создаёт набор с явно переданными параметрами для установки в теме.
  const AppElevation({
    required this.floating,
    required this.sheet,
    required this.dialog,
  });

  /// Тень плавающего элемента над основной поверхностью.
  final BoxShadow floating;

  /// Оформление нижней панели, которая перекрывает основное содержимое.
  final BoxShadow sheet;

  /// Тень диалога над затемнённым фоном.
  final BoxShadow dialog;
  @override
  AppElevation copyWith({
    BoxShadow? floating,
    BoxShadow? sheet,
    BoxShadow? dialog,
  }) => AppElevation(
    floating: floating ?? this.floating,
    sheet: sheet ?? this.sheet,
    dialog: dialog ?? this.dialog,
  );
  @override
  AppElevation lerp(covariant AppElevation? other, double interpolationAmount) {
    if (other == null) return this;
    return AppElevation(
      floating: BoxShadow.lerp(floating, other.floating, interpolationAmount)!,
      sheet: BoxShadow.lerp(sheet, other.sheet, interpolationAmount)!,
      dialog: BoxShadow.lerp(dialog, other.dialog, interpolationAmount)!,
    );
  }
}
