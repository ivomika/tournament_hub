import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/history/history_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец без записей или введённых данных.
final historyEmptyUseCase = WidgetbookUseCase(
  name: 'empty',
  builder: HistoryEmptyUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние экрана истории турниров.
abstract final class HistoryEmptyUseCase {
  /// Создаёт экземпляр экрана истории турниров для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(HistoryEmptyUseCase),
    child: HistoryFixture(empty: true),
  );
}
