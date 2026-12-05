import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/layouts/screen_layout/app_screen_layout_theme.dart';

/// Токены доступа зрителя, разрешаемые один раз для заданного контекста.
class SpectatorAccessScreenTheme extends AppScreenLayoutTheme {
  /// Фиксирует набор токенов доступа зрителя для заданной конфигурации.
  SpectatorAccessScreenTheme.of(super.context) : super.of() {
    heroHeading = desktop
        ? heading.copyWith(fontSize: secondaryHeroSize)
        : heading;
  }

  /// Стиль главного заголовка экрана.
  late final TextStyle heroHeading;
}
