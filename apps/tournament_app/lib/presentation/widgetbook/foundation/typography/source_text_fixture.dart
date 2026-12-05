part of 'package:tournament_app/presentation/widgetbook/foundation/typography/typography_comparison.dart';

/// Показывает воспроизводимое состояние типографики при заданных входных данных.
class SourceTextFixture extends StatelessWidget {
  /// Выбирает одну роль типографики для измеряемого сравнения с прототипом.
  const SourceTextFixture({required this.role, super.key});

  /// Определяет текстовый стиль из темы и локализованную строку, на которой он измеряется.
  final SourceTextRole role;
  @override
  Widget build(BuildContext context) {
    final appearance = Theme.of(context),
        styles = AppTextStyles(appearance),
        localizations = FoundationLocalizations.of(context);
    final style = switch (role) {
      SourceTextRole.display => styles.display,
      SourceTextRole.heading => styles.heading,
      SourceTextRole.title => styles.title,
      SourceTextRole.body => styles.body,
      SourceTextRole.label => styles.label,
      SourceTextRole.caption => styles.caption,
      SourceTextRole.compactHeader => styles.compactHeader,
      SourceTextRole.comfortableHeader => styles.comfortableHeader,
    };
    final value = switch (role) {
      SourceTextRole.display => localizations.typeSource0,
      SourceTextRole.heading => localizations.typeSource1,
      SourceTextRole.title => localizations.typeSource2,
      SourceTextRole.body => localizations.typeSource3,
      SourceTextRole.label => localizations.typeSource4,
      SourceTextRole.caption => localizations.typeSource5,
      SourceTextRole.compactHeader => localizations.typeSource6,
      SourceTextRole.comfortableHeader => localizations.typeSource7,
    };
    return SizedBox(
      width: appearance.extension<FoundationLayout>()!.fullWidth,
      child: Text(
        value,
        style: style.copyWith(color: appearance.colorScheme.onSurface),
      ),
    );
  }
}
