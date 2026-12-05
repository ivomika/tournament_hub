import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/shape/app_shape.dart';
import 'package:tournament_app/presentation/design_system/foundation/layout/foundation_sample_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/borders/app_border_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/typography/app_text_styles.dart';
import 'package:tournament_app/presentation/design_system/components/avatar/app_avatar_size.dart';
import 'package:tournament_app/presentation/l10n/generated/foundation_localizations.dart';
import 'package:tournament_app/presentation/widgetbook/components/avatar/avatar_fixture.dart';
import 'package:tournament_app/presentation/widgetbook/components/surface/surface_comparison.dart';
import 'package:tournament_app/presentation/widgetbook/comparison/comparison_spec.dart';
import 'package:tournament_app/presentation/widgetbook/visual_viewport.dart';
part 'package:tournament_app/presentation/widgetbook/foundation/shape/shape_sample_fixture.dart';

/// Поддерживаемые варианты форм поверхностей и их визуальное назначение.
enum ShapeSample {
  /// Форма отдельного интерактивного элемента.
  control,

  /// Форма поверхности, вложенной в основную панель.
  nested,

  /// Базовая форма самостоятельной поверхности.
  surface,

  /// Форма крупного блока для группировки содержимого.
  panel,

  /// Капсульная форма с полностью округлёнными концами.
  pill,
}

/// Задаёт измеряемые состояния форм поверхностей для сравнения с прототипом.
abstract final class ShapeComparison {
  /// Сценарии и контрольные параметры сравнения этого элемента с прототипом.
  static final spec = ComparisonSpec(
    component: 'shape',
    title: 'Foundation Shape',
    baselineTolerance: 1,
    goldenDirectory: 'lib/presentation/design_system/foundation/shape/golden',
    scenarios: [
      for (final viewport in VisualViewport.values) ...[
        for (final sample in ShapeSample.values)
          ComparisonScenario(
            id: '${viewport.name}-radius-${sample.name}',
            title: '${viewport.name} · ${sample.name}',
            viewport: viewport,
            webSelector:
                '#foundations .kit-radius:nth-child(${sample.index + 1})',
            builder: (context) => ShapeSampleFixture(sample: sample),
            controls: const [
              ComparisonControl.type(
                id: 'shape',
                webSelector: ':scope',
                type: DecoratedBox,
                properties: [
                  ComparisonProperty.rect,
                  ComparisonProperty.background,
                  ComparisonProperty.radius,
                  ComparisonProperty.borderWidth,
                ],
              ),
            ],
          ),
        ComparisonScenario(
          id: '${viewport.name}-circle',
          title: '${viewport.name} · circle',
          viewport: viewport,
          webSelector: '#c-avatar .kit-avatar-size-64 .profile-monogram',
          builder: _circle,
          controls: const [
            ComparisonControl.type(
              id: 'circle',
              webSelector: ':scope',
              type: DecoratedBox,
              properties: [
                ComparisonProperty.rect,
                ComparisonProperty.radius,
                ComparisonProperty.background,
                ComparisonProperty.borderWidth,
              ],
            ),
          ],
        ),
      ],
      ...SurfaceComparison.spec.scenarios,
    ],
  );
  static Widget _circle(BuildContext context) => const AvatarFixture(
    size: AppAvatarSize.large,
    shape: AppAvatarShape.round,
  );
}
