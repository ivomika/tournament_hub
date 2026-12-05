part of 'package:tournament_app/presentation/widgetbook/foundation/spacing/spacing_comparison.dart';

/// Показывает воспроизводимое состояние системы отступов при заданных входных данных.
class SpacingBarFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец системы отступов для визуального сценария.
  const SpacingBarFixture({required this.sample, super.key});

  /// Детерминированный вариант оформления, выбранный для предпросмотра.
  final SpacingSample sample;
  @override
  Widget build(BuildContext context) {
    final appearance = Theme.of(context),
        runtimeSpacing = appearance.extension<AppSpacing>()!,
        runtimeFoundationSampleMetrics = appearance
            .extension<FoundationSampleMetrics>()!;
    final extent = switch (sample) {
      SpacingSample.space4 => runtimeSpacing.space4,
      SpacingSample.space8 => runtimeSpacing.space8,
      SpacingSample.space12 => runtimeSpacing.space12,
      SpacingSample.space16 => runtimeSpacing.space16,
      SpacingSample.space20 => runtimeSpacing.space20,
      SpacingSample.space24 => runtimeSpacing.space24,
      SpacingSample.space32 => runtimeSpacing.space32,
      SpacingSample.space48 => runtimeSpacing.space48,
      SpacingSample.space64 => runtimeSpacing.space64,
    };
    return SizedBox(
      width: extent,
      height: runtimeFoundationSampleMetrics.barHeight,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: appearance.colorScheme.primary,
          borderRadius: runtimeFoundationSampleMetrics.barRadius,
        ),
      ),
    );
  }
}
