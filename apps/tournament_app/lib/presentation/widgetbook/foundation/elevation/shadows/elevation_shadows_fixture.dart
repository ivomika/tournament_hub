part of 'package:tournament_app/presentation/widgetbook/foundation/elevation/shadows/shadows_use_case.dart';

/// Показывает воспроизводимое состояние уровней высоты поверхностей при заданных входных данных.
class ElevationShadowsFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец уровней высоты поверхностей для визуального сценария.
  const ElevationShadowsFixture({super.key});
  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      for (final sample in ElevationSample.values)
        Padding(
          padding: EdgeInsets.all(
            Theme.of(context).extension<AppSpacing>()!.space32,
          ),
          child: ShadowSampleFixture(sample: sample),
        ),
    ],
  );
}
