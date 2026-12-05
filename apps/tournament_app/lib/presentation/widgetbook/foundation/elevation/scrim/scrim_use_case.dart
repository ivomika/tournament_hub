import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/design_system/foundation/layout/foundation_sample_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/layout/foundation_layout.dart';
part 'package:tournament_app/presentation/widgetbook/foundation/elevation/scrim/scrim_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final elevationScrimUseCase = WidgetbookUseCase(
  name: 'Scrim / surface / raised',
  builder: ElevationScrimUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние уровней высоты поверхностей.
abstract final class ElevationScrimUseCase {
  /// Создаёт экземпляр уровней высоты поверхностей для предпросмотра.
  static Widget build(BuildContext context) => const ScrimFixture();
}
