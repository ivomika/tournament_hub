import 'package:flutter/widgets.dart';
import 'package:tournament_app/app/bootstrap/entrypoints/bootstrap_application.dart';
import 'package:tournament_app/app/bootstrap/execution/bootstrap_runner.dart';
import 'package:tournament_app/app/composition/dependencies/app_loggers.dart';
import 'package:tournament_app/app/composition/dependencies/application_bootstrap_plan.dart';
import 'package:tournament_app/app/navigation/coordination/app_navigation_session.dart';
import 'package:tournament_app/presentation/design_system/foundation/theme/app_theme.dart';

/// Запускает клиент после подготовки зависимостей, необходимых до первого кадра.
abstract final class AppBootstrap {
  /// Инициализирует Flutter и обязательные ресурсы. При сбое освобождает ресурсы и возвращает исходную ошибку.
  static Future<void> run() async {
    WidgetsFlutterBinding.ensureInitialized();
    final loggers = AppLoggers.console();
    final runner = BootstrapRunner<AppNavigationSession>(
      plan: ApplicationBootstrapPlan.create(loggers: loggers),
      logger: loggers.bootstrap,
    );
    try {
      await runner.runBeforeApp();
      runApp(BootstrapApplication(runner: runner, theme: AppTheme.dark()));
    } catch (error, stackTrace) {
      await runner.close();
      Error.throwWithStackTrace(error, stackTrace);
    }
  }
}
