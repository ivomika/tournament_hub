import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/spectator_access/spectator_access_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final spectatorAccessDistributionUseCase = WidgetbookUseCase(
  name: 'distribution',
  builder: SpectatorAccessDistributionUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние доступа зрителя.
abstract final class SpectatorAccessDistributionUseCase {
  /// Создаёт экземпляр доступа зрителя для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(SpectatorAccessDistributionUseCase),
    child: SpectatorAccessFixture(address: false),
  );
}
