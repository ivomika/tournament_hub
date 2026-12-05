import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/widgets/roster_row/roster_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец с недоступными действиями.
final disabledRosterUseCase = WidgetbookUseCase(
  name: 'disabled',
  builder: DisabledRosterUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние строки состава турнира.
abstract final class DisabledRosterUseCase {
  /// Создаёт экземпляр строки состава турнира для предпросмотра.
  static Widget build(BuildContext context) =>
      const RosterFixture(disabled: true);
}
