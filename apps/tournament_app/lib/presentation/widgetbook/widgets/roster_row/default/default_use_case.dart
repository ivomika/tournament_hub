import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/widgets/roster_row/roster_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец в базовом состоянии.
final defaultRosterUseCase = WidgetbookUseCase(
  name: 'default',
  builder: DefaultRosterUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние строки состава турнира.
abstract final class DefaultRosterUseCase {
  /// Создаёт экземпляр строки состава турнира для предпросмотра.
  static Widget build(BuildContext context) => const RosterFixture();
}
