import 'package:tournament_app/presentation/widgetbook/components/component_preview.dart';
import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/components/navigation_item/navigation_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец с недоступными действиями.
final navigationDisabledUseCase = WidgetbookUseCase(
  name: 'disabled',
  builder: NavigationDisabledUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние элемента навигации.
abstract final class NavigationDisabledUseCase {
  /// Создаёт экземпляр элемента навигации для предпросмотра.
  static Widget build(BuildContext context) => const ComponentPreview(
    padded: true,
    child: NavigationFixture(disabled: true),
  );
}
