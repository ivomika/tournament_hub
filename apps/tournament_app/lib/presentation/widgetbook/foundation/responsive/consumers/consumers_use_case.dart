import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/foundation/responsive/responsive_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final responsiveConsumersUseCase = WidgetbookUseCase(
  name: 'consumers',
  builder: ResponsiveConsumersUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние адаптивных раскладок.
abstract final class ResponsiveConsumersUseCase {
  /// Создаёт экземпляр адаптивных раскладок для предпросмотра.
  static Widget build(BuildContext context) =>
      const ResponsiveFixture(scaled: false);
}
