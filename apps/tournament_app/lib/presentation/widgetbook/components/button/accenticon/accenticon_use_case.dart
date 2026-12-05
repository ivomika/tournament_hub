import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/components/button/button_states_preview.dart';
import 'package:tournament_app/presentation/design_system/components/button/app_button_theme.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final accenticonButtonUseCase = WidgetbookUseCase(
  name: 'accentIcon',
  builder: AccentIconButtonUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние кнопки действия.
abstract final class AccentIconButtonUseCase {
  /// Создаёт экземпляр кнопки действия для предпросмотра.
  static Widget build(BuildContext context) =>
      const ButtonStatesPreview(kind: AppButtonKind.accentIcon);
}
