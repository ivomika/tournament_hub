import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/widgets/section_header/header_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final headerEditUseCase = WidgetbookUseCase(
  name: 'edit',
  builder: HeaderEditUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние заголовка секции с действием.
abstract final class HeaderEditUseCase {
  /// Создаёт экземпляр заголовка секции с действием для предпросмотра.
  static Widget build(BuildContext context) =>
      const HeaderFixture(sample: HeaderSample.edit);
}
