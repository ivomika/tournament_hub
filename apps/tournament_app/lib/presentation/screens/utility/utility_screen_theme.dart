import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/layouts/screen_layout/app_screen_layout_theme.dart';

/// Токены экрана ожидания или ошибки, разрешаемые один раз для заданного контекста.
class UtilityScreenTheme extends AppScreenLayoutTheme {
  /// Фиксирует набор токенов экрана ожидания или ошибки для заданной конфигурации.
  UtilityScreenTheme.of(BuildContext context) : super.of(context) {
    error = Theme.of(context).colorScheme.error;
  }

  /// Пользовательское описание ошибки. При отсутствии ошибка не показывается.
  late final Color error;
}
