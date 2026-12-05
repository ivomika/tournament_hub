import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/components/metric/app_metric.dart';
import 'package:tournament_app/presentation/l10n/generated/foundation_localizations.dart';

/// Показывает воспроизводимое состояние показателя статистики при заданных входных данных.
class MetricFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец показателя статистики для визуального сценария.
  const MetricFixture({
    this.kind = AppMetricKind.plain,
    this.zero = false,
    this.long = false,
    super.key,
  });

  /// Вариант представления, от которого зависят оформление и доступные действия.
  final AppMetricKind kind;

  /// Значение базового токена, используемое при настройке варианта отображения.
  final bool zero;

  /// Подставляет длинную подпись показателя для проверки размещения текста.
  final bool long;
  String _resolveValue() {
    if (zero) return '0';
    if (kind == AppMetricKind.achievement) return '3';
    return '12';
  }

  @override
  Widget build(BuildContext context) {
    final localizations = FoundationLocalizations.of(context),
        label = kind == AppMetricKind.achievement
            ? localizations.metricWins
            : localizations.metricTournaments,
        value = _resolveValue();
    return AppMetric(
      kind: kind,
      value: value,
      label: long ? '$label $label' : label,
      semanticLabel: localizations.metricSummary(label, value),
    );
  }
}
