import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/screens/roster/roster_screen.dart';
import 'package:tournament_app/presentation/state/roster/roster_state.dart';

/// Показывает воспроизводимое состояние экрана состава турнира при заданных входных данных.
class RosterFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец экрана состава турнира для визуального сценария.
  const RosterFixture({super.key});

  /// Оставляет кнопку активной в примере без побочных эффектов при нажатии.
  static void action() {}
  @override
  Widget build(BuildContext context) => RosterScreen(
    state: RosterScreenState(
      contextLabel: 'Пятничный турнир · 4 гостя',
      guests: [
        RosterGuest(name: 'Иван', initials: 'И', onRemove: action),
        RosterGuest(name: 'Алексей', initials: 'А', onRemove: action),
        RosterGuest(name: 'Мария', initials: 'М', onRemove: action),
        RosterGuest(name: 'Олег', initials: 'О', onRemove: action),
      ],
    ),
    onBack: action,
    onAdd: action,
    onConnect: action,
    onDeal: action,
  );
}
