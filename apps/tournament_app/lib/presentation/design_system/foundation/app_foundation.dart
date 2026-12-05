import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/theme/app_theme.dart';

/// Общая точка сборки для чтения базовых токенов приложения.
class AppFoundation {
  /// Стандартный набор значений для тёмной темы приложения.
  const AppFoundation.dark();

  /// Собирает ThemeData для Material и регистрирует расширения дизайн-системы.
  ThemeData get materialTheme => AppTheme.dark();
}
