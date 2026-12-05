import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/components/qr_code/qr_fixture.dart';
import 'package:tournament_app/presentation/widgetbook/components/qr_code/qr_payload_sample.dart';

/// Публикует в Widgetbook демонстрационный образец с короткой ссылкой.
final qrShortLinkUseCase = WidgetbookUseCase(
  name: 'Short link',
  builder: QrShortLinkUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние показа QR-кода.
abstract final class QrShortLinkUseCase {
  /// Создаёт экземпляр показа QR-кода для предпросмотра.
  static Widget build(BuildContext context) => QrFixture(
    withCode: false,
    data: context.knobs.string(
      label: 'QR payload',
      initialValue: QrPayloadSample.shortLink.data,
    ),
  );
}
