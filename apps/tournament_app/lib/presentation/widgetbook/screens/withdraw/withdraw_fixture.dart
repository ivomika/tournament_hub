import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/l10n/generated/foundation_localizations.dart';
import 'package:tournament_app/presentation/state/base/view_model/player_display.dart';
import 'package:tournament_app/presentation/screens/withdraw/withdraw_screen.dart';
import 'package:tournament_app/presentation/state/withdraw/withdraw_state.dart';

/// Показывает воспроизводимое состояние подтверждения выхода участника при заданных входных данных.
class WithdrawFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец подтверждения выхода участника для визуального сценария.
  const WithdrawFixture({super.key});

  /// Оставляет кнопку активной в примере без побочных эффектов при нажатии.
  static void action() {}
  @override
  Widget build(BuildContext context) => WithdrawScreen(
    state: WithdrawScreenState(
      description: FoundationLocalizations.of(context).screenWithdrawNote,
      player: const PlayerDisplay(
        character: "Scorpion",
        name: "Алексей",
        initials: "SC",
      ),
      title: FoundationLocalizations.of(context).screenWithdrawTitle("Алексея"),
    ),
    onConfirm: action,
    onCancel: action,
  );
}
