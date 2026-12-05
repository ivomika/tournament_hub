part of 'package:tournament_app/presentation/widgetbook/foundation/elevation/elevation_comparison.dart';

/// Показывает воспроизводимое состояние уровней высоты поверхностей при заданных входных данных.
class ShadowSampleFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец уровней высоты поверхностей для визуального сценария.
  const ShadowSampleFixture({
    this.sample = ElevationSample.floating,
    this.source = false,
    super.key,
  });

  /// Детерминированный вариант оформления, выбранный для предпросмотра.
  final ElevationSample sample;

  /// Использует подпись образца из прототипа вместо названия выбранного уровня высоты.
  final bool source;
  @override
  Widget build(BuildContext context) {
    final appearance = Theme.of(context),
        runtimeElevation = appearance.extension<AppElevation>()!,
        runtimeFoundationSampleMetrics = appearance
            .extension<FoundationSampleMetrics>()!,
        localizations = FoundationLocalizations.of(context);
    final shadow = switch (sample) {
      ElevationSample.floating => runtimeElevation.floating,
      ElevationSample.sheet => runtimeElevation.sheet,
      ElevationSample.dialog => runtimeElevation.dialog,
    };
    final label = source
        ? localizations.elevationSource
        : switch (sample) {
            ElevationSample.floating => localizations.elevationFloating,
            ElevationSample.sheet => localizations.elevationSheet,
            ElevationSample.dialog => localizations.elevationDialog,
          };
    return SizedBox(
      width: appearance.extension<FoundationLayout>()!.fullWidth,
      height: runtimeFoundationSampleMetrics.shapeExtent,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: appearance.colorScheme.surface,
          borderRadius: appearance.extension<AppShape>()!.surface,
          boxShadow: [shadow],
        ),
        child: Align(
          alignment: runtimeFoundationSampleMetrics.center,
          child: Text(
            label,
            style: AppTextStyles(appearance).caption
                .copyWith(fontSize: runtimeFoundationSampleMetrics.fontSize),
          ),
        ),
      ),
    );
  }
}
