import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/colors/app_theme_colors.dart';
import 'package:tournament_app/presentation/design_system/foundation/colors/palette/color_palette.dart';
import 'package:tournament_app/presentation/widgetbook/foundation/foundation_scenario_host.dart';
import 'package:tournament_app/presentation/l10n/generated/foundation_localizations.dart';
import 'package:widgetbook/widgetbook.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final colorsUseCase = WidgetbookUseCase(
  name: 'Dark palette',
  builder: SemanticPalettePreview.build,
);

/// Подготавливает варианты палитры для предпросмотра и визуальных проверок.
abstract final class SemanticPalettePreview {
  /// Создаёт экземпляр палитры для предпросмотра.
  static Widget build(BuildContext context) {
    return const FoundationScenarioHost(child: Builder(builder: buildSamples));
  }

  /// Строит варианты палитры для визуального сравнения.
  static Widget buildSamples(BuildContext context) {
    final strings = FoundationLocalizations.of(context);
    final colors = AppThemeColors(Theme.of(context));
    return ColorPalette(
      title: strings.colorsTitle,
      description: strings.colorsDescription,
      samples: List.unmodifiable([
        (label: strings.background, value: colors.background),
        (label: strings.characterIce, value: colors.characterIce),
        (label: strings.characterFan, value: colors.characterFan),
        (label: strings.characterStorm, value: colors.characterStorm),
        (label: strings.surface, value: colors.surface),
        (label: strings.surfaceRaised, value: colors.surfaceRaised),
        (label: strings.border, value: colors.border),
        (label: strings.borderStrong, value: colors.borderStrong),
        (label: strings.textPrimary, value: colors.textPrimary),
        (label: strings.textSecondary, value: colors.textSecondary),
        (label: strings.textMuted, value: colors.textMuted),
        (label: strings.disabledSurface, value: colors.disabledSurface),
        (label: strings.disabledContent, value: colors.disabledContent),
        (label: strings.accent, value: colors.accent),
        (label: strings.accentHovered, value: colors.accentHovered),
        (label: strings.accentPressed, value: colors.accentPressed),
        (label: strings.focus, value: colors.focus),
        (label: strings.onAccent, value: colors.onAccent),
        (label: strings.accentContainer, value: colors.accentContainer),
        (label: strings.onAccentContainer, value: colors.onAccentContainer),
        (label: strings.success, value: colors.success),
        (label: strings.successContainer, value: colors.successContainer),
        (label: strings.onSuccessContainer, value: colors.onSuccessContainer),
        (label: strings.warning, value: colors.warning),
        (label: strings.warningContainer, value: colors.warningContainer),
        (label: strings.onWarningContainer, value: colors.onWarningContainer),
        (label: strings.danger, value: colors.danger),
        (label: strings.dangerContainer, value: colors.dangerContainer),
        (label: strings.onDangerContainer, value: colors.onDangerContainer),
        (label: strings.information, value: colors.information),
        (
          label: strings.informationContainer,
          value: colors.informationContainer,
        ),
        (
          label: strings.onInformationContainer,
          value: colors.onInformationContainer,
        ),
      ]),
    );
  }
}
