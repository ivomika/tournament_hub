import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/components/status_label/status_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final statusWinUseCase = WidgetbookUseCase(
  name: 'win',
  builder: StatusWinUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние подписи статуса.
abstract final class StatusWinUseCase {
  /// Создаёт экземпляр подписи статуса для предпросмотра.
  static Widget build(BuildContext context) =>
      const StatusFixture(sample: StatusSample.win);
}
