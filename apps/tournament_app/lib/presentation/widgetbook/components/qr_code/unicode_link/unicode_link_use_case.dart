import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/components/qr_code/qr_fixture.dart';
import 'package:tournament_app/presentation/widgetbook/components/qr_code/qr_payload_sample.dart';

/// Публикует в Widgetbook демонстрационный образец со ссылкой, содержащей символы Unicode.
final qrUnicodeLinkUseCase = WidgetbookUseCase(
  name: 'Unicode link',
  builder: QrUnicodeLinkUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние показа QR-кода.
abstract final class QrUnicodeLinkUseCase {
  /// Создаёт экземпляр показа QR-кода для предпросмотра.
  static Widget build(BuildContext context) => QrFixture(
    withCode: false,
    data: context.knobs.string(
      label: 'QR payload',
      initialValue: QrPayloadSample.unicodeLink.data,
    ),
  );
}
