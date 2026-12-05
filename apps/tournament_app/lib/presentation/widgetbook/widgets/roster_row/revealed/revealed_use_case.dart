import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/widgets/roster_row/roster_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final revealedRosterUseCase = WidgetbookUseCase(
  name: 'revealed',
  builder: RevealedRosterUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние строки состава турнира.
abstract final class RevealedRosterUseCase {
  /// Создаёт экземпляр строки состава турнира для предпросмотра.
  static Widget build(BuildContext context) =>
      const RosterFixture(revealed: true);
}
