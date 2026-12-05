import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/design_system/widgets/bracket_node/app_bracket_node.dart';
import 'package:tournament_app/presentation/widgetbook/widgets/bracket_node/bracket_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец после успешного завершения подготовки.
final bracketReadyUseCase = WidgetbookUseCase(
  name: 'ready',
  builder: BracketReadyUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние узла турнирной сетки.
abstract final class BracketReadyUseCase {
  /// Создаёт экземпляр узла турнирной сетки для предпросмотра.
  static Widget build(BuildContext context) =>
      const BracketFixture(state: AppBracketState.ready);
}
