import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/design_system/foundation/icons/app_icon.dart';
import 'package:tournament_app/presentation/design_system/foundation/icons/app_icon_theme.dart';
import 'package:tournament_app/presentation/design_system/foundation/icons/app_glyph.dart';
import 'package:tournament_app/presentation/design_system/foundation/spacing/app_spacing.dart';
part 'package:tournament_app/presentation/widgetbook/foundation/icons/slots/icon_slots_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final iconSlotsUseCase = WidgetbookUseCase(
  name: 'Slots / colors / RTL',
  builder: IconSlotsUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние пиктограмм.
abstract final class IconSlotsUseCase {
  /// Создаёт экземпляр пиктограмм для предпросмотра.
  static Widget build(BuildContext context) => const IconSlotsFixture();
}
