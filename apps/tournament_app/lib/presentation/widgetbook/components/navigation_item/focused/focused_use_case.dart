import 'package:tournament_app/presentation/widgetbook/components/component_preview.dart';
import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/components/navigation_item/navigation_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец в состоянии клавиатурного фокуса.
final navigationFocusedUseCase = WidgetbookUseCase(
  name: 'focused',
  builder: NavigationFocusedUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние элемента навигации.
abstract final class NavigationFocusedUseCase {
  /// Создаёт экземпляр элемента навигации для предпросмотра.
  static Widget build(BuildContext context) => const ComponentPreview(
    padded: true,
    child: NavigationFixture(state: WidgetState.focused),
  );
}
