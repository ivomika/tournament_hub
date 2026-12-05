import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/tournament/tournament_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец для формата Round Robin.
final tournamentRrUseCase = WidgetbookUseCase(
  name: 'rr',
  builder: TournamentRrUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние экрана текущего турнира.
abstract final class TournamentRrUseCase {
  /// Создаёт экземпляр экрана текущего турнира для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(TournamentRrUseCase),
    child: TournamentFixture(sample: TournamentSample.rr),
  );
}
