import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/screens/home/home_screen.dart';
import 'package:tournament_app/presentation/state/home/home_state.dart';

/// Показывает воспроизводимое состояние главного экрана при заданных входных данных.
class HomeFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец главного экрана для визуального сценария.
  const HomeFixture({required this.active, super.key});

  /// Показывает карточку существующего турнира вместо пустой главной.
  final bool active;

  /// Оставляет действия доступными для предпросмотра без переходов между экранами.
  static void action() {}
  @override
  Widget build(BuildContext context) => HomeScreen(
    state: active
        ? HomeScreenState.withTournament(
            name: 'Пятничный турнир',
            formatLabel: 'Double Elimination',
            participantCountLabel: '· 8 участников',
            stage: 'Верхняя сетка · Раунд 2',
            stageHighlights: const [false, true, false, false],
          )
        : const HomeScreenState(),
    onHistory: action,
    onProfile: action,
    onCreate: action,
    onContinue: action,
  );
}
