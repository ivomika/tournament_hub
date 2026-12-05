import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/widgets/dialog/dialog_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец в базовом состоянии.
final dialogDefaultUseCase = WidgetbookUseCase(
  name: 'default',
  builder: DialogDefaultUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние диалога подтверждения.
abstract final class DialogDefaultUseCase {
  /// Создаёт экземпляр диалога подтверждения для предпросмотра.
  static Widget build(BuildContext context) => const DialogFixture();
}
