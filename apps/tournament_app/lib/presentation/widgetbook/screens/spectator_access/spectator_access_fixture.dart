import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/l10n/generated/foundation_localizations.dart';
import 'package:tournament_app/presentation/screens/spectator_access/spectator_access_screen.dart';
import 'package:tournament_app/presentation/state/spectator_access/spectator_access_state.dart';

/// Показывает воспроизводимое состояние доступа зрителя при заданных входных данных.
class SpectatorAccessFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец доступа зрителя для визуального сценария.
  const SpectatorAccessFixture({required this.address, super.key});

  /// Читаемый адрес, который можно открыть или скопировать.
  final bool address;

  /// Оставляет кнопку активной в примере без побочных эффектов при нажатии.
  static void action() {}
  @override
  Widget build(BuildContext context) {
    final localizations = FoundationLocalizations.of(context);
    return SpectatorAccessScreen(
      state: SpectatorAccessScreenState(
        qrPayload: 'http://host.local/spectator',
        note: address
            ? localizations.screenSpectatorNote
            : localizations.screenSpectatorDistributionNote,
        noteBelowCode: !address,
        scanHint: address ? null : localizations.screenScan,
        address: address ? 'http://host.local/spectator' : null,
      ),
      onBack: action,
      onCopy: action,
    );
  }
}
