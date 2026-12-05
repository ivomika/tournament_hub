import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/tie/tie_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final tieEqualPointsUseCase = WidgetbookUseCase(
  name: 'equal_points',
  builder: TieEqualPointsUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние экрана участников с равными очками.
abstract final class TieEqualPointsUseCase {
  /// Создаёт экземпляр экрана участников с равными очками для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(TieEqualPointsUseCase),
    child: TieFixture(),
  );
}
