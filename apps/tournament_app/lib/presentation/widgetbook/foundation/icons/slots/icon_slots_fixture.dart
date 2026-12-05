part of 'package:tournament_app/presentation/widgetbook/foundation/icons/slots/slots_use_case.dart';

/// Показывает воспроизводимое состояние пиктограмм при заданных входных данных.
class IconSlotsFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец пиктограмм для визуального сценария.
  const IconSlotsFixture({super.key});
  @override
  Widget build(BuildContext context) {
    final gap = Theme.of(context).extension<AppSpacing>()!.space16;
    return Wrap(
      spacing: gap,
      runSpacing: gap,
      children: [
        for (final size in AppIconSize.values)
          AppIcon(AppGlyph.trash, size: size),
        for (final tone in AppIconTone.values)
          AppIcon(AppGlyph.check, tone: tone),
        const Directionality(
          textDirection: TextDirection.rtl,
          child: AppIcon(AppGlyph.arrow),
        ),
      ],
    );
  }
}
