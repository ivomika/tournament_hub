import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/widgets/roster_row/roster_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец в состоянии клавиатурного фокуса.
final focusRosterUseCase = WidgetbookUseCase(
  name: 'focus',
  builder: FocusRosterUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние строки состава турнира.
abstract final class FocusRosterUseCase {
  /// Создаёт экземпляр строки состава турнира для предпросмотра.
  static Widget build(BuildContext context) =>
      const RosterFixture(focused: true);
}
