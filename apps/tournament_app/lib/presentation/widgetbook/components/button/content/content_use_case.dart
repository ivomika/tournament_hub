import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/components/button/button_fixture.dart';
import 'package:tournament_app/presentation/design_system/foundation/spacing/app_spacing.dart';
part 'package:tournament_app/presentation/widgetbook/components/button/content/content_button_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final contentButtonUseCase = WidgetbookUseCase(
  name: 'Content / long label',
  builder: ContentButtonUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние кнопки действия.
abstract final class ContentButtonUseCase {
  /// Создаёт экземпляр кнопки действия для предпросмотра.
  static Widget build(BuildContext context) => const ContentButtonFixture();
}
