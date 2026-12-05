import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/components/status_label/status_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final statusLiveUseCase = WidgetbookUseCase(
  name: 'live',
  builder: StatusLiveUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние подписи статуса.
abstract final class StatusLiveUseCase {
  /// Создаёт экземпляр подписи статуса для предпросмотра.
  static Widget build(BuildContext context) =>
      const StatusFixture(sample: StatusSample.live);
}
