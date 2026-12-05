import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/design_system/components/score/app_score.dart';
import 'package:tournament_app/presentation/widgetbook/components/score/score_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final scorePairUseCase = WidgetbookUseCase(
  name: 'pair',
  builder: ScorePairUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние представления счёта.
abstract final class ScorePairUseCase {
  /// Создаёт экземпляр представления счёта для предпросмотра.
  static Widget build(BuildContext context) =>
      const ScoreFixture(kind: AppScoreKind.pair, sample: ScoreSample.initial);
}
