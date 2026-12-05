import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/spacing/app_spacing.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/foundation/icons/icon_comparison.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final iconUseCase = WidgetbookUseCase(
  name: 'Исходные glyphs',
  builder: IconUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние пиктограмм.
abstract final class IconUseCase {
  /// Создаёт экземпляр пиктограмм для предпросмотра.
  static Widget build(BuildContext context) => Wrap(
    spacing: Theme.of(context).extension<AppSpacing>()!.space16,
    runSpacing: Theme.of(context).extension<AppSpacing>()!.space16,
    children: [
      for (final scenario in IconComparison.spec.scenarios)
        Builder(builder: scenario.builder),
    ],
  );
}
