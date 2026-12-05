import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/layouts/screen_layout/app_screen_layout_theme.dart';

/// Токены экрана настроек приложения, разрешаемые один раз для заданного контекста.
class SettingsScreenTheme extends AppScreenLayoutTheme {
  /// Фиксирует набор токенов экрана настроек приложения для заданной конфигурации.
  SettingsScreenTheme.of(super.context) : super.of() {
    heroHeading = desktop
        ? heading.copyWith(fontSize: secondaryHeroSize)
        : heading;
  }

  /// Стиль главного заголовка экрана.
  late final TextStyle heroHeading;
}
