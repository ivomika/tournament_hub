import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/roster/roster_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final rosterGuestsUseCase = WidgetbookUseCase(
  name: 'guests',
  builder: RosterGuestsUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние экрана состава турнира.
abstract final class RosterGuestsUseCase {
  /// Создаёт экземпляр экрана состава турнира для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(RosterGuestsUseCase),
    child: RosterFixture(),
  );
}
