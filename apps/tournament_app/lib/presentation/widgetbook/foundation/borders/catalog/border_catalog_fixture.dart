part of 'package:tournament_app/presentation/widgetbook/foundation/borders/catalog/catalog_use_case.dart';

/// Показывает воспроизводимое состояние образцов обводки при заданных входных данных.
class BorderCatalogFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец образцов обводки для визуального сценария.
  const BorderCatalogFixture({super.key});
  @override
  Widget build(BuildContext context) => Wrap(
    spacing: Theme.of(context).extension<AppSpacing>()!.space16,
    runSpacing: Theme.of(context).extension<AppSpacing>()!.space16,
    children: [
      for (final sample in BorderSample.values) _BorderSample(sample: sample),
    ],
  );
}
