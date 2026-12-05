import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/match_result/match_result_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final matchResultFt10UseCase = WidgetbookUseCase(
  name: 'ft10',
  builder: MatchResultFt10UseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние формы результата схватки.
abstract final class MatchResultFt10UseCase {
  /// Создаёт экземпляр формы результата схватки для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(MatchResultFt10UseCase),
    child: MatchResultFixture(
      key: const ValueKey(MatchResultSample.ft10),
      sample: MatchResultSample.ft10,
    ),
  );
}
