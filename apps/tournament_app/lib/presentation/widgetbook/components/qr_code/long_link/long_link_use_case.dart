import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/components/qr_code/qr_fixture.dart';
import 'package:tournament_app/presentation/widgetbook/components/qr_code/qr_payload_sample.dart';

/// Публикует в Widgetbook демонстрационный образец с длинной ссылкой.
final qrLongLinkUseCase = WidgetbookUseCase(
  name: 'Long link',
  builder: QrLongLinkUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние показа QR-кода.
abstract final class QrLongLinkUseCase {
  /// Создаёт экземпляр показа QR-кода для предпросмотра.
  static Widget build(BuildContext context) => QrFixture(
    withCode: false,
    data: context.knobs.string(
      label: 'QR payload',
      initialValue: QrPayloadSample.longLink.data,
    ),
  );
}
