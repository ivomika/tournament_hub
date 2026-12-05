import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/widgets/disclosure/disclosure_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец в свёрнутом состоянии.
final disclosureClosedUseCase = WidgetbookUseCase(
  name: 'closed',
  builder: DisclosureClosedUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние раскрываемого блока.
abstract final class DisclosureClosedUseCase {
  /// Создаёт экземпляр раскрываемого блока для предпросмотра.
  static Widget build(BuildContext context) => const DisclosureFixture();
}
