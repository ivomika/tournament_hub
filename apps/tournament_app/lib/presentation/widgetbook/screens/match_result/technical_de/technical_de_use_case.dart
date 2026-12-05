import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/match_result/match_result_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец с техническим результатом в Double Elimination.
final matchResultTechnicalDeUseCase = WidgetbookUseCase(
  name: 'technical_de',
  builder: MatchResultTechnicalDeUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние формы результата схватки.
abstract final class MatchResultTechnicalDeUseCase {
  /// Создаёт экземпляр формы результата схватки для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(MatchResultTechnicalDeUseCase),
    child: MatchResultFixture(
      key: const ValueKey(MatchResultSample.technicalDe),
      sample: MatchResultSample.technicalDe,
    ),
  );
}
