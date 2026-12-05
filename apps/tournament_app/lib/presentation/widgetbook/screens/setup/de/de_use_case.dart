import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/setup/setup_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец для формата Double Elimination.
final setupDeUseCase = WidgetbookUseCase(
  name: 'de',
  builder: SetupDeUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние настройки турнира.
abstract final class SetupDeUseCase {
  /// Создаёт экземпляр настройки турнира для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(SetupDeUseCase),
    child: SetupFixture(format: TournamentFormatDisplay.doubleElimination),
  );
}
