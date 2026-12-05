import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/design_system/components/score/app_score.dart';
import 'package:tournament_app/presentation/widgetbook/components/score/score_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец с заданным значением.
final scoreFixedUseCase = WidgetbookUseCase(
  name: 'fixed',
  builder: ScoreFixedUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние представления счёта.
abstract final class ScoreFixedUseCase {
  /// Создаёт экземпляр представления счёта для предпросмотра.
  static Widget build(BuildContext context) =>
      const ScoreFixture(kind: AppScoreKind.fixed, sample: ScoreSample.result);
}
