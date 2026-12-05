import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/l10n/generated/foundation_localizations.dart';
import 'package:tournament_app/presentation/screens/result_locked/result_locked_screen.dart';
import 'package:tournament_app/presentation/state/result_locked/result_locked_state.dart';

/// Показывает воспроизводимое состояние экрана заблокированного результата при заданных входных данных.
class ResultLockedFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец экрана заблокированного результата для визуального сценария.
  const ResultLockedFixture({super.key});

  /// Оставляет кнопку активной в примере без побочных эффектов при нажатии.
  static void action() {}
  @override
  Widget build(BuildContext context) => ResultLockedScreen(
    state: ResultLockedScreenState(
      title: 'Пятничный турнир',
      matchLabel: 'Матч 1',
      pairingLabel: 'Sub-Zero · Иван — Scorpion · Алексей',
      reason: FoundationLocalizations.of(context).screenLockedReason,
    ),
    onBack: action,
    onShare: action,
    onCorrect: null,
  );
}
