part of 'package:tournament_app/presentation/widgetbook/foundation/elevation/scrim/scrim_use_case.dart';

/// Показывает воспроизводимое состояние уровней высоты поверхностей при заданных входных данных.
class ScrimFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец уровней высоты поверхностей для визуального сценария.
  const ScrimFixture({super.key});
  @override
  Widget build(BuildContext context) {
    final appearance = Theme.of(context),
        runtimeFoundationSampleMetrics = appearance
            .extension<FoundationSampleMetrics>()!;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final base in [
          appearance.colorScheme.surface,
          appearance.colorScheme.surfaceContainerHigh,
        ])
          SizedBox(
            width: appearance.extension<FoundationLayout>()!.fullWidth,
            height: runtimeFoundationSampleMetrics.shapeExtent,
            child: Stack(
              fit: StackFit.expand,
              children: [
                DecoratedBox(decoration: BoxDecoration(color: base)),
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: appearance.colorScheme.scrim,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
