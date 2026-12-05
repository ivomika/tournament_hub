import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/widgets/identity/identity_fixture.dart';
import 'package:tournament_app/presentation/design_system/widgets/identity/app_identity_theme.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final stackedIdentityUseCase = WidgetbookUseCase(
  name: 'stacked',
  builder: StackedIdentityUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние блока имени и аватара участника.
abstract final class StackedIdentityUseCase {
  /// Создаёт экземпляр блока имени и аватара участника для предпросмотра.
  static Widget build(BuildContext context) =>
      const IdentityFixture(layout: AppIdentityLayout.stacked);
}
