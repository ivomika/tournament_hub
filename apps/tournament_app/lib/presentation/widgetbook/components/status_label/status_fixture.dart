import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/components/status_label/app_status_label.dart';
import 'package:tournament_app/presentation/l10n/generated/foundation_localizations.dart';

/// Поддерживаемые варианты подписи статуса и их визуальное назначение.
enum StatusSample {
  /// Подпись текущей активной схватки.
  live,

  /// Подпись выигранной схватки.
  win,

  /// Подпись проигранной схватки.
  loss,

  /// Подпись набранного количества очков.
  points,
}

/// Показывает воспроизводимое состояние подписи статуса при заданных входных данных.
class StatusFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец подписи статуса для визуального сценария.
  const StatusFixture({this.sample = StatusSample.live, super.key});

  /// Детерминированный вариант оформления, выбранный для предпросмотра.
  final StatusSample sample;
  @override
  Widget build(BuildContext context) {
    final localizations = FoundationLocalizations.of(context);
    return AppStatusLabel(
      text: switch (sample) {
        StatusSample.live => localizations.statusLive,
        StatusSample.win => localizations.statusWin,
        StatusSample.loss => localizations.statusLoss,
        StatusSample.points => localizations.statusPoints,
      },
      kind: switch (sample) {
        StatusSample.live => AppStatusKind.live,
        StatusSample.points => AppStatusKind.points,
        _ => AppStatusKind.outcome,
      },
      tone: sample == StatusSample.loss
          ? AppStatusTone.error
          : AppStatusTone.accent,
    );
  }
}
