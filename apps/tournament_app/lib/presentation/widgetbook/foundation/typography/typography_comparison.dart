import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/typography/app_text_styles.dart';
import 'package:tournament_app/presentation/design_system/foundation/layout/foundation_layout.dart';
import 'package:tournament_app/presentation/l10n/generated/foundation_localizations.dart';
import 'package:tournament_app/presentation/widgetbook/comparison/comparison_spec.dart';
import 'package:tournament_app/presentation/widgetbook/visual_viewport.dart';
part 'package:tournament_app/presentation/widgetbook/foundation/typography/source_text_fixture.dart';

/// Роли типографики, сопоставленные образцам текста в прототипе.
enum SourceTextRole {
  /// Крупная надпись бренда на первом экране.
  display,

  /// Основной заголовок экрана.
  heading,

  /// Заголовок раздела или название турнира.
  title,

  /// Основной текст. Пример содержит латиницу, кириллицу и цифры.
  body,

  /// Подпись интерактивного действия.
  label,

  /// Вспомогательный текст для метаданных и пояснений.
  caption,

  /// Заголовок в компактной шапке.
  compactHeader,

  /// Заголовок в шапке с большим доступным пространством.
  comfortableHeader,
}

/// Задаёт измеряемые состояния типографики для сравнения с прототипом.
abstract final class TypographyComparison {
  /// Сценарии и контрольные параметры сравнения этого элемента с прототипом.
  static final spec = ComparisonSpec(
    component: 'typography',
    title: 'Foundation Typography',
    geometryTolerance: 0.5,
    baselineTolerance: 1,
    goldenDirectory:
        'lib/presentation/design_system/foundation/typography/catalog/golden',
    scenarios: [
      for (final viewport in VisualViewport.values)
        for (final role in SourceTextRole.values)
          ComparisonScenario(
            id: '${viewport.name}-${role.name.toLowerCase()}',
            title: '${viewport.name} · ${role.name}',
            viewport: viewport,
            webSelector:
                '#typography .kit-type-row:nth-of-type(${role.index + 2}) .kit-type-example',
            note: role == SourceTextRole.title
                ? 'CSS line-height32.5px / Flutter33px; font baseline estimate отличается на1.208px. Явный допуск baseline1.25px только для Title; ручных offsets нет.'
                : null,
            builder: (context) => SourceTextFixture(role: role),
            controls: [
              ComparisonControl.text(
                id: 'text',
                webSelector: ':scope',
                baselineTolerance: role == SourceTextRole.title ? 1.25 : null,
                value: _source[role.index],
                properties: const [
                  ComparisonProperty.rect,
                  ComparisonProperty.fontSize,
                  ComparisonProperty.fontWeight,
                  ComparisonProperty.lineHeight,
                  ComparisonProperty.color,
                  ComparisonProperty.baseline,
                ],
              ),
            ],
          ),
    ],
  );
  static const _source = [
    'TOURNAMENT HUB.',
    'Твой следующий турнир',
    'Пятничный турнир',
    'Основной текст · Aa Бб 012345',
    'Продолжить турнир',
    'Метаданные и пояснения · FT2',
    'Новый турнир',
    'Новый турнир',
  ];
}
