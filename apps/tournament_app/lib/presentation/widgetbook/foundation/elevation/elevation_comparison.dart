import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/elevation/app_elevation.dart';
import 'package:tournament_app/presentation/design_system/foundation/layout/foundation_layout.dart';
import 'package:tournament_app/presentation/design_system/foundation/layout/foundation_sample_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/shape/app_shape.dart';
import 'package:tournament_app/presentation/design_system/foundation/typography/app_text_styles.dart';
import 'package:tournament_app/presentation/l10n/generated/foundation_localizations.dart';
import 'package:tournament_app/presentation/widgetbook/comparison/comparison_spec.dart';
import 'package:tournament_app/presentation/widgetbook/visual_viewport.dart';
part 'package:tournament_app/presentation/widgetbook/foundation/elevation/shadow_sample_fixture.dart';

/// Поддерживаемые варианты уровней высоты поверхностей и их визуальное назначение.
enum ElevationSample {
  /// Небольшая поверхность, визуально приподнятая над основным экраном.
  floating,

  /// Открытый лист с доступными вариантами.
  sheet,

  /// Приподнятая поверхность модального диалога.
  dialog,
}

/// Задаёт измеряемые состояния уровней высоты поверхностей для сравнения с прототипом.
abstract final class ElevationComparison {
  /// Сценарии и контрольные параметры сравнения этого элемента с прототипом.
  static final spec = ComparisonSpec(
    component: 'elevation',
    title: 'Foundation Elevation',
    baselineTolerance: 1,
    goldenDirectory:
        'lib/presentation/design_system/foundation/elevation/golden',
    scenarios: [
      for (final viewport in VisualViewport.values)
        ComparisonScenario(
          id: '${viewport.name}-floating',
          title: '${viewport.name} · floating',
          viewport: viewport,
          capturePadding: 64,
          webSelector: '#foundations .kit-shadow-demo',
          builder: _source,
          controls: const [
            ComparisonControl.type(
              id: 'surface',
              webSelector: ':scope',
              type: DecoratedBox,
              properties: [
                ComparisonProperty.rect,
                ComparisonProperty.background,
                ComparisonProperty.radius,
              ],
            ),
            ComparisonControl.text(
              id: 'label',
              webSelector: ':scope',
              textRange: true,
              value: 'floating · 0 8 24 / #07080b80',
              geometryTolerance: 0.5,
              properties: [
                ComparisonProperty.center,
                ComparisonProperty.width,
                ComparisonProperty.fontSize,
                ComparisonProperty.fontWeight,
                ComparisonProperty.color,
                ComparisonProperty.baseline,
              ],
            ),
          ],
          note: 'Shadow24 CSS / Flutter: geometry/color роли одинаковы; raster показывает возможную разницу blur shader. Внешние64px включены в capture, тень не обрезана.',
        ),
    ],
  );
  static Widget _source(BuildContext context) =>
      const ShadowSampleFixture(source: true);
}
