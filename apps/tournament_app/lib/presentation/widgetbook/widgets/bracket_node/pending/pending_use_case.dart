import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/design_system/widgets/bracket_node/app_bracket_node.dart';
import 'package:tournament_app/presentation/widgetbook/widgets/bracket_node/bracket_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец до подтверждения результата.
final bracketPendingUseCase = WidgetbookUseCase(
  name: 'pending',
  builder: BracketPendingUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние узла турнирной сетки.
abstract final class BracketPendingUseCase {
  /// Создаёт экземпляр узла турнирной сетки для предпросмотра.
  static Widget build(BuildContext context) =>
      const BracketFixture(state: AppBracketState.pending);
}
