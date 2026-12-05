import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/state/base/view_model/player_display.dart';
import 'package:tournament_app/presentation/screens/distribution/distribution_screen.dart';
import 'package:tournament_app/presentation/state/distribution/distribution_state.dart';
export 'package:tournament_app/presentation/state/distribution/distribution_state.dart';

/// Показывает воспроизводимое состояние экрана распределения персонажей при заданных входных данных.
class DistributionFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец экрана распределения персонажей для визуального сценария.
  const DistributionFixture({super.key});

  /// Оставляет кнопку активной в примере без побочных эффектов при нажатии.
  static void action() {}
  @override
  Widget build(BuildContext context) => DistributionScreen(
    state: DistributionScreenState(
      players: const [
        PlayerDisplay(character: 'Sub-Zero', name: 'Иван', initials: 'SZ'),
        PlayerDisplay(character: 'Scorpion', name: 'Алексей', initials: 'SC'),
        PlayerDisplay(character: 'Kitana', name: 'Мария', initials: 'KT'),
        PlayerDisplay(character: 'Raiden', name: 'Олег', initials: 'RD'),
      ],
    ),
    onBack: action,
    onShare: action,
    onStart: action,
  );
}
