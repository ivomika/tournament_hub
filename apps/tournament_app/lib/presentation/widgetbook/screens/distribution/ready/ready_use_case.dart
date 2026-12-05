import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/distribution/distribution_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец после успешного завершения подготовки.
final distributionReadyUseCase = WidgetbookUseCase(
  name: 'ready',
  builder: DistributionReadyUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние экрана распределения персонажей.
abstract final class DistributionReadyUseCase {
  /// Создаёт экземпляр экрана распределения персонажей для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(DistributionReadyUseCase),
    child: DistributionFixture(),
  );
}
