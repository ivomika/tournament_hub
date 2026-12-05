import 'package:tournament_app/presentation/widgetbook/components/component_preview.dart';
import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/components/segmented_choice/segmented_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец в состоянии клавиатурного фокуса.
final segmentedFocusedUseCase = WidgetbookUseCase(
  name: 'focused',
  builder: SegmentedFocusedUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние выбора из видимых вариантов.
abstract final class SegmentedFocusedUseCase {
  /// Создаёт экземпляр выбора из видимых вариантов для предпросмотра.
  static Widget build(BuildContext context) => const ComponentPreview(
    padded: true,
    child: SegmentedFixture(focused: true),
  );
}
