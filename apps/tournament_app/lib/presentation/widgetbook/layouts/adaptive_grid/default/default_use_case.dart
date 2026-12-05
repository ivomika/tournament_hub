import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/components/component_preview.dart';
import 'package:tournament_app/presentation/design_system/layouts/adaptive_grid/app_adaptive_grid.dart';
import 'package:tournament_app/presentation/design_system/widgets/roster_row/app_roster_row.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_screen_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_responsive.dart';
part 'package:tournament_app/presentation/widgetbook/layouts/adaptive_grid/default/adaptive_grid_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец в базовом состоянии.
final adaptiveGridDefaultUseCase = WidgetbookUseCase(
  name: 'default',
  builder: AdaptiveGridDefaultUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние адаптивной раскладки сетки.
abstract final class AdaptiveGridDefaultUseCase {
  /// Создаёт экземпляр адаптивной раскладки сетки для предпросмотра.
  static Widget build(BuildContext context) =>
      const ComponentPreview(padded: true, child: AdaptiveGridFixture());
}
