part of 'package:tournament_app/presentation/widgetbook/widgets/history_entry/default/default_use_case.dart';

/// Показывает воспроизводимое состояние карточки истории турнира при заданных входных данных.
class HistoryEntryFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец карточки истории турнира для визуального сценария.
  const HistoryEntryFixture({super.key});

  /// Оставляет кнопку активной в примере без побочных эффектов при нажатии.
  static void action() {}
  @override
  Widget build(BuildContext context) => AppHistoryEntry(
    name: 'Пятничный турнир',
    dateLabel: '14 октября · DE',
    winnerCharacter: 'Kitana',
    winnerName: 'Мария',
    initials: 'KT',
    onOpen: action,
    prominent: true,
  );
}
