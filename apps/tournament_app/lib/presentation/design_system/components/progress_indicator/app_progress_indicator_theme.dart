import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/spacing/app_spacing.dart';
import 'package:tournament_app/presentation/design_system/foundation/motion/app_progress_metrics.dart';

/// Метрики и цвета трека линейного индикатора ожидания.
class AppProgressIndicatorTheme {
  /// Использует оформление индикатора из темы и базовые цвета при отсутствии переопределения.
  AppProgressIndicatorTheme.of(BuildContext context) {
    final theme = Theme.of(context);
    gap = theme.extension<AppSpacing>()!.space4;
    metrics = theme.extension<AppProgressMetrics>()!;
    color = theme.progressIndicatorTheme.color ?? theme.colorScheme.primary;
    track =
        theme.progressIndicatorTheme.linearTrackColor ??
        theme.colorScheme.surfaceContainerHigh;
  }

  /// Метрики высоты и формы линейного индикатора.
  late final AppProgressMetrics metrics;

  /// Цвет движущейся части индикатора.
  late final Color color;

  /// Цвет незаполненной области индикатора.
  late final Color track;

  /// Зазор между движущейся частью и треком, также используемый как размер концевой метки.
  late final double gap;
}
