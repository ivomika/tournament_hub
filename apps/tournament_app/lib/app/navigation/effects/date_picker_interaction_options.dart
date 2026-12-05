/// Параметры выбора календарного дня с включённым диапазоном допустимых значений.
final class DatePickerInteractionOptions {
  /// Убирает время из дат и отклоняет перевёрнутый диапазон или начальную дату вне него.
  DatePickerInteractionOptions({
    required DateTime initialDate,
    required DateTime currentDate,
    required DateTime firstDate,
    required DateTime lastDate,
  }) : initialDate = DateTime(
         initialDate.year,
         initialDate.month,
         initialDate.day,
       ),
       currentDate = DateTime(
         currentDate.year,
         currentDate.month,
         currentDate.day,
       ),
       firstDate = DateTime(firstDate.year, firstDate.month, firstDate.day),
       lastDate = DateTime(lastDate.year, lastDate.month, lastDate.day) {
    if (this.lastDate.isBefore(this.firstDate) ||
        this.initialDate.isBefore(this.firstDate) ||
        this.initialDate.isAfter(this.lastDate)) {
      throw ArgumentError('Invalid date picker range');
    }
  }

  /// День, выбранный при открытии календаря.
  final DateTime initialDate;

  /// День, который календарь выделяет как сегодняшний.
  final DateTime currentDate;

  /// Самая ранняя доступная дата включительно.
  final DateTime firstDate;

  /// Самая поздняя доступная дата включительно.
  final DateTime lastDate;
}
