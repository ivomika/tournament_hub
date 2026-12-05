import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/foundation/colors/colors_comparison.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final sourceColorsUseCase = WidgetbookUseCase(
  name: 'Source roles / comparison',
  builder: SourceColorsUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние палитры.
abstract final class SourceColorsUseCase {
  /// Создаёт экземпляр палитры для предпросмотра.
  static Widget build(BuildContext context) => ListView(
    children: [
      for (final scenario in ColorsComparison.spec.scenarios.take(16))
        Builder(builder: scenario.builder),
    ],
  );
}
