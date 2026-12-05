import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_screen_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_control_metrics.dart';

/// Параметры оформления панорамируемой карты матчей с масштабированием и соединительными линиями.
class AppBracketMapTheme {
  /// Загружает из темы метрики полотна, диапазон масштаба и оформление связей.
  AppBracketMapTheme.of(BuildContext context) {
    final runtimeTheme = Theme.of(context),
        runtimeScreenMetrics = runtimeTheme.extension<AppScreenMetrics>()!;
    grid = runtimeScreenMetrics.bracketGrid;
    dot = runtimeScreenMetrics.bracketDot;
    stroke = runtimeScreenMetrics.bracketStroke;
    minScale = runtimeScreenMetrics.bracketScaleMin;
    maxScale = runtimeScreenMetrics.bracketScaleMax;
    zero = runtimeTheme.extension<AppControlMetrics>()!.zero;
    gridColor = runtimeTheme.colorScheme.outlineVariant;
    edgeColor = runtimeTheme.colorScheme.outline;
    label = runtimeTheme.textTheme.bodySmall!.copyWith(
      color: runtimeTheme.colorScheme.onSurfaceVariant,
    );
    origin = runtimeScreenMetrics.topLeft;
  }

  /// Расстояние между точками фоновой сетки.
  late final double grid;

  /// Радиус точки на полотне.
  late final double dot;

  /// Толщина линии между матчами.
  late final double stroke;

  /// Нижняя граница масштаба полотна.
  late final double minScale;

  /// Верхняя граница масштаба полотна.
  late final double maxScale;

  /// Нулевой токен для оси без отступа или смещения.
  late final double zero;

  /// Цвет точек фоновой сетки.
  late final Color gridColor;

  /// Цвет линий, соединяющих матчи.
  late final Color edgeColor;

  /// Стиль подписи области на полотне.
  late final TextStyle label;

  /// Точка выравнивания полотна относительно видимой области.
  late final Alignment origin;
}
