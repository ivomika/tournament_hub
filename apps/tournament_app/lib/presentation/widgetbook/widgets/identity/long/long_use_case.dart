import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/widgets/identity/identity_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец с длинным демонстрационным текстом.
final longIdentityUseCase = WidgetbookUseCase(
  name: 'long',
  builder: LongIdentityUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние блока имени и аватара участника.
abstract final class LongIdentityUseCase {
  /// Создаёт экземпляр блока имени и аватара участника для предпросмотра.
  static Widget build(BuildContext context) =>
      const IdentityFixture(participant: true, long: true);
}
