import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/match_result/match_result_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец с техническим результатом в Round Robin.
final matchResultTechnicalRrUseCase = WidgetbookUseCase(
  name: 'technical_rr',
  builder: MatchResultTechnicalRrUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние формы результата схватки.
abstract final class MatchResultTechnicalRrUseCase {
  /// Создаёт экземпляр формы результата схватки для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(MatchResultTechnicalRrUseCase),
    child: MatchResultFixture(
      key: const ValueKey(MatchResultSample.technicalRr),
      sample: MatchResultSample.technicalRr,
    ),
  );
}
