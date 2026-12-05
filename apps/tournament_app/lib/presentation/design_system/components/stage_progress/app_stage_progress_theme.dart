import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/spacing/app_spacing.dart';
import 'package:tournament_app/presentation/design_system/foundation/shape/app_shape.dart';

/// Размеры и цветовое различие сегментов индикатора этапов.
class AppStageProgressTheme {
  /// Подбирает цвет выделенных и ожидающих этапов, высоту и расстояния из общей темы.
  AppStageProgressTheme.of(BuildContext context) {
    final runtimeTheme = Theme.of(context),
        runtimeSpacing = runtimeTheme.extension<AppSpacing>()!;
    height = runtimeSpacing.space8;
    gap = runtimeSpacing.space8;
    radius = runtimeTheme.extension<AppShape>()!.pill;
    current = runtimeTheme.colorScheme.primary;
    upcoming = runtimeTheme.colorScheme.surfaceContainerHigh;
  }

  /// Высота элемента в логических пикселях.
  late final double height;

  /// Горизонтальное пространство между сегментами.
  late final double gap;

  /// Скругления внешних углов элемента.
  late final BorderRadius radius;

  /// Цвет выделенного сегмента.
  late final Color current;

  /// Цвет сегмента, оставленного без подсветки.
  late final Color upcoming;
}
