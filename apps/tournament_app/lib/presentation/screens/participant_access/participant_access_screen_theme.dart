import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/layouts/screen_layout/app_screen_layout_theme.dart';

/// Токены подключения участника, разрешаемые один раз для заданного контекста.
class ParticipantAccessScreenTheme extends AppScreenLayoutTheme {
  /// Фиксирует набор токенов подключения участника для заданной конфигурации.
  ParticipantAccessScreenTheme.of(super.context) : super.of() {
    heroHeading = desktop
        ? heading.copyWith(fontSize: secondaryHeroSize)
        : heading;
  }

  /// Стиль главного заголовка экрана.
  late final TextStyle heroHeading;
}
