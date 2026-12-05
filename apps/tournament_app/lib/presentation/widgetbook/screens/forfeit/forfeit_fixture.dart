import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/l10n/generated/foundation_localizations.dart';
import 'package:tournament_app/presentation/state/base/view_model/player_display.dart';
import 'package:tournament_app/presentation/screens/forfeit/forfeit_screen.dart';
import 'package:tournament_app/presentation/state/forfeit/forfeit_state.dart';

/// Показывает воспроизводимое состояние подтверждения технического поражения при заданных входных данных.
class ForfeitFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец подтверждения технического поражения для визуального сценария.
  const ForfeitFixture({super.key});

  /// Оставляет кнопку активной в примере без побочных эффектов при нажатии.
  static void action() {}
  @override
  Widget build(BuildContext context) => ForfeitScreen(
    state: ForfeitScreenState(
      description: FoundationLocalizations.of(context).screenForfeitNote,
      player: const PlayerDisplay(
        character: "Scorpion",
        name: "Алексей",
        initials: "SC",
      ),
      title: FoundationLocalizations.of(context).screenForfeitTitle("Алексею"),
    ),
    onConfirm: action,
    onCancel: action,
  );
}
