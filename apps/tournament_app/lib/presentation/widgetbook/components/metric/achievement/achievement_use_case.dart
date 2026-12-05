import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/design_system/components/metric/app_metric.dart';
import 'package:tournament_app/presentation/widgetbook/components/metric/metric_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final metricAchievementUseCase = WidgetbookUseCase(
  name: 'achievement',
  builder: MetricAchievementUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние показателя статистики.
abstract final class MetricAchievementUseCase {
  /// Создаёт экземпляр показателя статистики для предпросмотра.
  static Widget build(BuildContext context) =>
      const MetricFixture(kind: AppMetricKind.achievement);
}
