import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/components/score/app_score.dart';
import 'package:tournament_app/presentation/l10n/generated/foundation_localizations.dart';

/// Поддерживаемые варианты представления счёта и их визуальное назначение.
enum ScoreSample {
  /// Состояние до ввода результата.
  initial,

  /// Отображение подтверждённого результата.
  result,

  /// Двузначное значение для проверки устойчивости раскладки.
  twoDigits,
}

/// Показывает воспроизводимое состояние представления счёта при заданных входных данных.
class ScoreFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец представления счёта для визуального сценария.
  const ScoreFixture({
    this.kind = AppScoreKind.pair,
    this.sample = ScoreSample.initial,
    super.key,
  });

  /// Вариант представления, от которого зависят оформление и доступные действия.
  final AppScoreKind kind;

  /// Детерминированный вариант оформления, выбранный для предпросмотра.
  final ScoreSample sample;
  @override
  Widget build(BuildContext context) {
    final localizations = FoundationLocalizations.of(context);
    final left = switch (sample) {
          ScoreSample.initial => '0',
          ScoreSample.result => '2',
          ScoreSample.twoDigits => '10',
        },
        right = switch (sample) {
          ScoreSample.initial => '0',
          ScoreSample.result => '1',
          ScoreSample.twoDigits => '8',
        };
    return kind == AppScoreKind.pair
        ? AppScore.pair(
            left: left,
            right: right,
            separator: localizations.scoreSeparator,
            semanticLabel: localizations.scorePairLabel(left, right),
          )
        : AppScore.fixed(
            left: left,
            semanticLabel: localizations.scoreFixedLabel(left),
          );
  }
}
