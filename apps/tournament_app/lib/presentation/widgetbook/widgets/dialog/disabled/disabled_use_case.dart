import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/widgets/dialog/dialog_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец с недоступными действиями.
final dialogDisabledUseCase = WidgetbookUseCase(
  name: 'disabled',
  builder: DialogDisabledUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние диалога подтверждения.
abstract final class DialogDisabledUseCase {
  /// Создаёт экземпляр диалога подтверждения для предпросмотра.
  static Widget build(BuildContext context) =>
      const DialogFixture(disabled: true);
}
