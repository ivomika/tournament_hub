import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/widgets/section_header/header_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец с длинным демонстрационным текстом.
final headerLongUseCase = WidgetbookUseCase(
  name: 'long',
  builder: HeaderLongUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние заголовка секции с действием.
abstract final class HeaderLongUseCase {
  /// Создаёт экземпляр заголовка секции с действием для предпросмотра.
  static Widget build(BuildContext context) =>
      const HeaderFixture(sample: HeaderSample.long);
}
