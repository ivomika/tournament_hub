import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/components/component_preview.dart';
import 'package:tournament_app/presentation/design_system/widgets/history_entry/app_history_entry.dart';
part 'package:tournament_app/presentation/widgetbook/widgets/history_entry/default/history_entry_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец в базовом состоянии.
final historyEntryDefaultUseCase = WidgetbookUseCase(
  name: 'default',
  builder: HistoryEntryDefaultUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние карточки истории турнира.
abstract final class HistoryEntryDefaultUseCase {
  /// Создаёт экземпляр карточки истории турнира для предпросмотра.
  static Widget build(BuildContext context) =>
      const ComponentPreview(padded: true, child: HistoryEntryFixture());
}
