import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/state/base/view_model/player_display.dart';
import 'package:tournament_app/presentation/screens/champion/champion_screen.dart';
import 'package:tournament_app/presentation/state/champion/champion_state.dart';

/// Показывает воспроизводимое состояние экрана чемпиона при заданных входных данных.
class ChampionFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец экрана чемпиона для визуального сценария.
  const ChampionFixture({super.key});

  /// Оставляет кнопку активной в примере без побочных эффектов при нажатии.
  static void action() {}
  @override
  Widget build(BuildContext context) => ChampionScreen(
    state: const ChampionScreenState(
      title: 'Пятничный турнир',
      winner: PlayerDisplay(character: 'Kitana', name: 'Мария', initials: 'KT'),
    ),
    onBack: action,
    onShare: action,
    onResults: action,
  );
}
