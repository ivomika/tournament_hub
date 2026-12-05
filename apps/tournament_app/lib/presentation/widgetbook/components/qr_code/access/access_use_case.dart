import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/components/qr_code/qr_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final qrAccessUseCase = WidgetbookUseCase(
  name: 'access',
  builder: QrAccessUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние показа QR-кода.
abstract final class QrAccessUseCase {
  /// Создаёт экземпляр показа QR-кода для предпросмотра.
  static Widget build(BuildContext context) => QrFixture(
    withCode: true,
    data: context.knobs.string(
      label: 'QR payload',
      initialValue: 'http://host.local/spectator',
    ),
  );
}
