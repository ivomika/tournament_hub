import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/match_result/match_result_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final matchResultCorrectionUseCase = WidgetbookUseCase(
  name: 'correction',
  builder: MatchResultCorrectionUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние формы результата схватки.
abstract final class MatchResultCorrectionUseCase {
  /// Создаёт экземпляр формы результата схватки для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(MatchResultCorrectionUseCase),
    child: MatchResultFixture(
      key: const ValueKey(MatchResultSample.correction),
      sample: MatchResultSample.correction,
    ),
  );
}
