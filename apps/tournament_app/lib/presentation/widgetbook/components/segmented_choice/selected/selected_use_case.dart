import 'package:tournament_app/presentation/widgetbook/components/component_preview.dart';
import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/components/segmented_choice/segmented_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final segmentedSelectedUseCase = WidgetbookUseCase(
  name: 'selected',
  builder: SegmentedSelectedUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние выбора из видимых вариантов.
abstract final class SegmentedSelectedUseCase {
  /// Создаёт экземпляр выбора из видимых вариантов для предпросмотра.
  static Widget build(BuildContext context) =>
      const ComponentPreview(padded: true, child: SegmentedFixture());
}
