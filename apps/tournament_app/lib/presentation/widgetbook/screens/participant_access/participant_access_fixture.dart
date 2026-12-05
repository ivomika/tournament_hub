import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/screens/participant_access/participant_access_screen.dart';
import 'package:tournament_app/presentation/state/participant_access/participant_access_state.dart';

/// Показывает воспроизводимое состояние подключения участника при заданных входных данных.
class ParticipantAccessFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец подключения участника для визуального сценария.
  const ParticipantAccessFixture({super.key});

  /// Оставляет кнопку активной в примере без побочных эффектов при нажатии.
  static void action() {}
  @override
  Widget build(BuildContext context) => ParticipantAccessScreen(
    state: ParticipantAccessScreenState(
      qrPayload: 'http://localhost/code=48271930615',
      code: "4827 1930 615",
    ),
    onBack: action,
  );
}
