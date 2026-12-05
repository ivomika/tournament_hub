import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/foundation/responsive/responsive_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final responsiveTextScaleUseCase = WidgetbookUseCase(
  name: 'text_scale',
  builder: ResponsiveTextScaleUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние адаптивных раскладок.
abstract final class ResponsiveTextScaleUseCase {
  /// Создаёт экземпляр адаптивных раскладок для предпросмотра.
  static Widget build(BuildContext context) =>
      const ResponsiveFixture(scaled: true);
}
