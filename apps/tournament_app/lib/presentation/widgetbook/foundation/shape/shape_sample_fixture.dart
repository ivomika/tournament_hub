part of 'package:tournament_app/presentation/widgetbook/foundation/shape/shape_comparison.dart';

/// Показывает воспроизводимое состояние форм поверхностей при заданных входных данных.
class ShapeSampleFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец форм поверхностей для визуального сценария.
  const ShapeSampleFixture({required this.sample, super.key});

  /// Детерминированный вариант оформления, выбранный для предпросмотра.
  final ShapeSample sample;
  @override
  Widget build(BuildContext context) {
    final appearance = Theme.of(context),
        runtimeShape = appearance.extension<AppShape>()!,
        runtimeFoundationSampleMetrics = appearance
            .extension<FoundationSampleMetrics>()!;
    final radius = switch (sample) {
      ShapeSample.control => runtimeShape.control,
      ShapeSample.nested => runtimeShape.nested,
      ShapeSample.surface => runtimeShape.surface,
      ShapeSample.panel => runtimeShape.panel,
      ShapeSample.pill => runtimeShape.pill,
    };
    return SizedBox.square(
      dimension: runtimeFoundationSampleMetrics.shapeExtent,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: appearance.colorScheme.surfaceContainerHigh,
          borderRadius: radius,
          border: Border.all(
            color: appearance.colorScheme.outlineVariant,
            width: appearance.extension<AppBorderMetrics>()!.hairline,
          ),
        ),
        child: Align(
          alignment: runtimeFoundationSampleMetrics.center,
          child: Text(
            FoundationLocalizations.of(context)
                .foundationMetricValue(radius.topLeft.x),
            style: AppTextStyles(appearance).caption
                .copyWith(fontSize: runtimeFoundationSampleMetrics.fontSize),
          ),
        ),
      ),
    );
  }
}
