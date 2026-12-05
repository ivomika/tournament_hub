import 'package:tournament_app/presentation/widgetbook/components/component_preview.dart';
import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/components/navigation_item/navigation_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final navigationHoveredUseCase = WidgetbookUseCase(
  name: 'hovered',
  builder: NavigationHoveredUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние элемента навигации.
abstract final class NavigationHoveredUseCase {
  /// Создаёт экземпляр элемента навигации для предпросмотра.
  static Widget build(BuildContext context) => const ComponentPreview(
    padded: true,
    child: NavigationFixture(state: WidgetState.hovered),
  );
}
