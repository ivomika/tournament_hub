import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_screen_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/spacing/app_spacing.dart';

/// Параметры оформления адаптивной сетки, которая перестраивает столбцы под доступную ширину.
class AppAdaptiveGridTheme {
  /// Вычисляет ширину ячейки после вычета интервалов из доступной ширины.
  AppAdaptiveGridTheme.of(BuildContext context, int columns, double maxWidth) {
    final runtimeTheme = Theme.of(context),
        runtimeScreenMetrics = runtimeTheme.extension<AppScreenMetrics>()!,
        runtimeSpacing = runtimeTheme.extension<AppSpacing>()!;
    gap = runtimeSpacing.space20;
    width =
        (maxWidth - gap * (columns - runtimeScreenMetrics.stackColumns)) /
        columns;
  }

  /// Интервал между строками и столбцами.
  late final double gap;

  /// Ширина одной ячейки с учётом доступной ширины, промежутков и числа колонок.
  late final double width;
}
