part of 'package:tournament_app/presentation/widgetbook/widgets/ranking_row/default/default_use_case.dart';

/// Показывает воспроизводимое состояние строки итоговой таблицы при заданных входных данных.
class RankingRowFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец строки итоговой таблицы для визуального сценария.
  const RankingRowFixture({super.key});
  @override
  Widget build(BuildContext context) {
    final appearance = AppScreenLayoutTheme.of(context);
    return Padding(
      padding: appearance.inset,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: appearance.min,
          children: [
            const AppRankingRow(
              value: '1',
              primary: 'Kitana',
              secondary: 'Мария',
              initials: 'KT',
              placement: AppRankValuePlacement.leading,
              featured: true,
            ),
            SizedBox(height: appearance.gap),
            const AppRankingRow(
              value: '2',
              primary: 'Sub-Zero',
              secondary: 'Иван',
              initials: 'SZ',
              placement: AppRankValuePlacement.leading,
            ),
            SizedBox(height: appearance.gap),
            const AppRankingRow(
              value: '12',
              primary: 'Scorpion',
              secondary: 'Алексей',
              initials: 'SC',
              placement: AppRankValuePlacement.trailing,
            ),
          ],
        ),
      ),
    );
  }
}
