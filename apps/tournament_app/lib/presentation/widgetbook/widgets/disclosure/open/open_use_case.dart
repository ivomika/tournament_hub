import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/widgets/disclosure/disclosure_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец в раскрытом состоянии.
final disclosureOpenUseCase = WidgetbookUseCase(
  name: 'open',
  builder: DisclosureOpenUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние раскрываемого блока.
abstract final class DisclosureOpenUseCase {
  /// Создаёт экземпляр раскрываемого блока для предпросмотра.
  static Widget build(BuildContext context) =>
      const DisclosureFixture(open: true);
}
