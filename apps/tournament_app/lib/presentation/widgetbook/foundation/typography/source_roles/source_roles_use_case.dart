import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/foundation/typography/typography_comparison.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final sourceTypographyUseCase = WidgetbookUseCase(
  name: 'Source roles / comparison',
  builder: SourceTypographyUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние типографики.
abstract final class SourceTypographyUseCase {
  /// Создаёт экземпляр типографики для предпросмотра.
  static Widget build(BuildContext context) => ListView(
    children: [
      for (final role in SourceTextRole.values) SourceTextFixture(role: role),
    ],
  );
}
