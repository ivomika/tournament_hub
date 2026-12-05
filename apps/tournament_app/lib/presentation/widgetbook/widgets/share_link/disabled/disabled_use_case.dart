import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/widgets/share_link/share_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец с недоступными действиями.
final shareDisabledUseCase = WidgetbookUseCase(
  name: 'disabled',
  builder: ShareDisabledUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние ссылки для предоставления доступа.
abstract final class ShareDisabledUseCase {
  /// Создаёт экземпляр ссылки для предоставления доступа для предпросмотра.
  static Widget build(BuildContext context) =>
      const ShareFixture(disabled: true);
}
