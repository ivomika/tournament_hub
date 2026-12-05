import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/components/surface/surface_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final nestedSurfaceUseCase = WidgetbookUseCase(
  name: 'nested',
  builder: NestedSurfaceUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние визуальной поверхности.
abstract final class NestedSurfaceUseCase {
  /// Создаёт экземпляр визуальной поверхности для предпросмотра.
  static Widget build(BuildContext context) =>
      const SurfaceFixture(nested: true);
}
