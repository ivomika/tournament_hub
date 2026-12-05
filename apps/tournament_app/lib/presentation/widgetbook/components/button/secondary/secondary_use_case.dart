import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/components/button/button_states_preview.dart';
import 'package:tournament_app/presentation/design_system/components/button/app_button_theme.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final secondaryButtonUseCase = WidgetbookUseCase(
  name: 'secondary',
  builder: SecondaryButtonUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние кнопки действия.
abstract final class SecondaryButtonUseCase {
  /// Создаёт экземпляр кнопки действия для предпросмотра.
  static Widget build(BuildContext context) =>
      const ButtonStatesPreview(kind: AppButtonKind.secondary);
}
