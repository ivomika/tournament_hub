import 'package:flutter/widgets.dart';
import 'package:tournament_app/presentation/design_system/foundation/theme/app_theme.dart';
import 'package:tournament_app/presentation/widgetbook/widgetbook_app.dart';

/// Точка сборки изолированного каталога компонентов и экранов.
abstract final class WidgetbookBootstrap {
  /// Запускает просмотр сценариев Widgetbook с темой приложения.
  static void run() {
    runApp(TournamentWidgetbookApp(theme: AppTheme.dark()));
  }
}
