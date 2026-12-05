import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/components/status_label/status_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final statusLossUseCase = WidgetbookUseCase(
  name: 'loss',
  builder: StatusLossUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние подписи статуса.
abstract final class StatusLossUseCase {
  /// Создаёт экземпляр подписи статуса для предпросмотра.
  static Widget build(BuildContext context) =>
      const StatusFixture(sample: StatusSample.loss);
}
