import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/widgetbook/widgetbook_catalog.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/visual_viewport.dart';
import 'package:tournament_app/presentation/widgetbook/foundation/foundation_scenario_host.dart';
part 'package:tournament_app/presentation/widgetbook/widgetbook_viewports.dart';

/// Оболочка preview-инструмента, не визуальный компонент продукта.
class TournamentWidgetbookApp extends StatelessWidget {
  /// Создаёт воспроизводимый образец этого каталога для визуального сценария.
  const TournamentWidgetbookApp({
    required this.theme,
    this.initialRoute = "/",
    super.key,
  });

  /// Локальная тема, с которой строится этот вариант.
  final ThemeData theme;

  /// Начальный адрес навигации, который получит оболочка предпросмотра.
  final String initialRoute;

  Widget _buildPreview(BuildContext context, Widget child) =>
      FoundationScenarioHost(theme: theme, child: child);

  @override
  Widget build(BuildContext context) {
    return Widgetbook.material(
      directories: widgetbookCatalog,
      initialRoute: initialRoute,
      appBuilder: _buildPreview,
      addons: [ViewportAddon(WidgetbookViewports.values)],
      themeMode: ThemeMode.dark,
      darkTheme: theme,
    );
  }
}
