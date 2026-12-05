import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/components/status_label/status_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final statusPointsUseCase = WidgetbookUseCase(
  name: 'points',
  builder: StatusPointsUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние подписи статуса.
abstract final class StatusPointsUseCase {
  /// Создаёт экземпляр подписи статуса для предпросмотра.
  static Widget build(BuildContext context) =>
      const StatusFixture(sample: StatusSample.points);
}
