import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/widgets/share_link/share_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец с длинным демонстрационным текстом.
final shareLongUseCase = WidgetbookUseCase(
  name: 'long',
  builder: ShareLongUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние ссылки для предоставления доступа.
abstract final class ShareLongUseCase {
  /// Создаёт экземпляр ссылки для предоставления доступа для предпросмотра.
  static Widget build(BuildContext context) => const ShareFixture(long: true);
}
