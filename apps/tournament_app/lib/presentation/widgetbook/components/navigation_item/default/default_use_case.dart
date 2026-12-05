import 'package:tournament_app/presentation/widgetbook/components/component_preview.dart';
import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/components/navigation_item/navigation_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец в базовом состоянии.
final navigationDefaultUseCase = WidgetbookUseCase(
  name: 'default',
  builder: NavigationDefaultUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние элемента навигации.
abstract final class NavigationDefaultUseCase {
  /// Создаёт экземпляр элемента навигации для предпросмотра.
  static Widget build(BuildContext context) =>
      const ComponentPreview(padded: true, child: NavigationFixture());
}
