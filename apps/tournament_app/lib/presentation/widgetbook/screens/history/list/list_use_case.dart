import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/history/history_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final historyListUseCase = WidgetbookUseCase(
  name: 'list',
  builder: HistoryListUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние экрана истории турниров.
abstract final class HistoryListUseCase {
  /// Создаёт экземпляр экрана истории турниров для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(HistoryListUseCase),
    child: HistoryFixture(empty: false),
  );
}
