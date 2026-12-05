import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/setup/setup_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец для формата Single Elimination.
final setupSeUseCase = WidgetbookUseCase(
  name: 'se',
  builder: SetupSeUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние настройки турнира.
abstract final class SetupSeUseCase {
  /// Создаёт экземпляр настройки турнира для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(SetupSeUseCase),
    child: SetupFixture(format: TournamentFormatDisplay.singleElimination),
  );
}
