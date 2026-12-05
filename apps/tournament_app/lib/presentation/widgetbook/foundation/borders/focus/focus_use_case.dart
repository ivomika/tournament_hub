import 'package:tournament_app/presentation/widgetbook/components/component_preview.dart';
import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/components/button/button_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец в состоянии клавиатурного фокуса.
final borderFocusUseCase = WidgetbookUseCase(
  name: 'Actual button focus',
  builder: BorderFocusUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние образцов обводки.
abstract final class BorderFocusUseCase {
  /// Создаёт экземпляр образцов обводки для предпросмотра.
  static Widget build(BuildContext context) => const ComponentPreview(
    padded: true,
    child: ButtonFixture(state: WidgetState.focused),
  );
}
