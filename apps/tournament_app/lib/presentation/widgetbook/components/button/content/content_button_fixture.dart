part of 'package:tournament_app/presentation/widgetbook/components/button/content/content_use_case.dart';

/// Показывает воспроизводимое состояние кнопки действия при заданных входных данных.
class ContentButtonFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец кнопки действия для визуального сценария.
  const ContentButtonFixture({super.key});
  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      const ButtonFixture(fill: false),
      SizedBox(height: Theme.of(context).extension<AppSpacing>()!.space24),
      const ButtonFixture(long: true),
    ],
  );
}
