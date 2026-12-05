import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/match_result/match_result_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final matchResultSaveErrorUseCase = WidgetbookUseCase(
  name: 'save_error',
  builder: MatchResultSaveErrorUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние формы результата схватки.
abstract final class MatchResultSaveErrorUseCase {
  /// Создаёт экземпляр формы результата схватки для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(MatchResultSaveErrorUseCase),
    child: MatchResultFixture(
      key: const ValueKey(MatchResultSample.error),
      sample: MatchResultSample.error,
    ),
  );
}
