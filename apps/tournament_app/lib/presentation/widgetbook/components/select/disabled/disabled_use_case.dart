import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/components/select/select_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец с недоступными действиями.
final selectDisabledUseCase = WidgetbookUseCase(
  name: 'disabled',
  builder: SelectDisabledUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние выбора из списка.
abstract final class SelectDisabledUseCase {
  /// Создаёт экземпляр выбора из списка для предпросмотра.
  static Widget build(BuildContext context) =>
      const SelectFixture(sample: SelectSample.disabled);
}
