import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/foundation/elevation/elevation_comparison.dart';
import 'package:tournament_app/presentation/design_system/foundation/spacing/app_spacing.dart';
part 'package:tournament_app/presentation/widgetbook/foundation/elevation/shadows/elevation_shadows_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final elevationShadowsUseCase = WidgetbookUseCase(
  name: 'Floating / sheet / dialog',
  builder: ElevationShadowsUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние уровней высоты поверхностей.
abstract final class ElevationShadowsUseCase {
  /// Создаёт экземпляр уровней высоты поверхностей для предпросмотра.
  static Widget build(BuildContext context) => const ElevationShadowsFixture();
}
