import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/widgets/disclosure/disclosure_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец с недоступными действиями.
final disclosureDisabledUseCase = WidgetbookUseCase(
  name: 'disabled',
  builder: DisclosureDisabledUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние раскрываемого блока.
abstract final class DisclosureDisabledUseCase {
  /// Создаёт экземпляр раскрываемого блока для предпросмотра.
  static Widget build(BuildContext context) =>
      const DisclosureFixture(disabled: true);
}
