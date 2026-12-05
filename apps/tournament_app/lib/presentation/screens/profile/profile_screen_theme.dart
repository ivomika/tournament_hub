import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/layouts/screen_layout/app_screen_layout_theme.dart';

/// Токены локального профиля, разрешаемые один раз для заданного контекста.
class ProfileScreenTheme extends AppScreenLayoutTheme {
  /// Фиксирует набор токенов локального профиля для заданной конфигурации.
  ProfileScreenTheme.of(super.context) : super.of() {
    recentRadius = desktop ? radius : BorderRadius.circular(zero);
    recentHover = raised;
    name = desktop ? heading.copyWith(fontSize: profileNameSize) : heading;
  }

  /// Имя, которое показывается в данном представлении.
  late final TextStyle name;

  /// Радиус углов блока последнего турнира в профиле.
  late final BorderRadius recentRadius;

  /// Цвет поверхности при наведении указателя.
  late final Color recentHover;
}
