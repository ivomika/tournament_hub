import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/components/score_choice/score_choice_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец с выбранной правой стороной.
final scoreChoiceRightUseCase = WidgetbookUseCase(
  name: 'right',
  builder: ScoreChoiceRightUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние выбора стороны результата.
abstract final class ScoreChoiceRightUseCase {
  /// Создаёт экземпляр выбора стороны результата для предпросмотра.
  static Widget build(BuildContext context) =>
      const ScoreChoiceFixture(selected: ScoreChoiceValue.right);
}
