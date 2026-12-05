import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/setup/setup_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец для формата Round Robin.
final setupRrUseCase = WidgetbookUseCase(
  name: 'rr',
  builder: SetupRrUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние настройки турнира.
abstract final class SetupRrUseCase {
  /// Создаёт экземпляр настройки турнира для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(SetupRrUseCase),
    child: SetupFixture(format: TournamentFormatDisplay.roundRobin),
  );
}
