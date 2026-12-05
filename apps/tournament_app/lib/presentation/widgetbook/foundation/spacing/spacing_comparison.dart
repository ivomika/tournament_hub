import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/spacing/app_spacing.dart';
import 'package:tournament_app/presentation/design_system/foundation/layout/foundation_sample_metrics.dart';
import 'package:tournament_app/presentation/widgetbook/comparison/comparison_spec.dart';
import 'package:tournament_app/presentation/widgetbook/visual_viewport.dart';
part 'package:tournament_app/presentation/widgetbook/foundation/spacing/spacing_bar_fixture.dart';

/// Поддерживаемые варианты системы отступов и их визуальное назначение.
enum SpacingSample {
  /// Шаг сетки отступов в 4 логических пикселя.
  space4,

  /// Шаг сетки отступов в 8 логических пикселей.
  space8,

  /// Шаг сетки отступов в 12 логических пикселей.
  space12,

  /// Шаг сетки отступов в 16 логических пикселей.
  space16,

  /// Шаг сетки отступов в 20 логических пикселей.
  space20,

  /// Шаг сетки отступов в 24 логических пикселя.
  space24,

  /// Шаг сетки отступов в 32 логических пикселя.
  space32,

  /// Шаг сетки отступов в 48 логических пикселей.
  space48,

  /// Шаг сетки отступов в 64 логических пикселя.
  space64,
}

/// Задаёт измеряемые состояния системы отступов для сравнения с прототипом.
abstract final class SpacingComparison {
  /// Сценарии и контрольные параметры сравнения этого элемента с прототипом.
  static final spec = ComparisonSpec(
    component: 'spacing',
    title: 'Foundation Spacing',
    goldenDirectory: 'lib/presentation/design_system/foundation/spacing/golden',
    scenarios: [
      for (final viewport in VisualViewport.values)
        for (final sample in SpacingSample.values)
          ComparisonScenario(
            id: '${viewport.name}-${sample.name}',
            title: '${viewport.name} · ${sample.name}',
            viewport: viewport,
            webSelector:
                '#foundations .kit-space-row:nth-of-type(${sample.index + 1}) .kit-space-bar',
            builder: (context) => SpacingBarFixture(sample: sample),
            controls: const [
              ComparisonControl.type(
                id: 'bar',
                webSelector: ':scope',
                type: DecoratedBox,
                properties: [
                  ComparisonProperty.rect,
                  ComparisonProperty.background,
                  ComparisonProperty.radius,
                ],
              ),
            ],
          ),
    ],
  );
}
