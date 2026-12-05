import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/widgets/identity/identity_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final inlineIdentityUseCase = WidgetbookUseCase(
  name: 'inline',
  builder: InlineIdentityUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние блока имени и аватара участника.
abstract final class InlineIdentityUseCase {
  /// Создаёт экземпляр блока имени и аватара участника для предпросмотра.
  static Widget build(BuildContext context) => const IdentityFixture();
}
