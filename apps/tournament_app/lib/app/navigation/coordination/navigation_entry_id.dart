/// Идентифицирует конкретное открытие маршрута в рамках навигационной сессии.
final class NavigationEntryId {
  /// Создаёт идентификатор из номера, выделенного навигационной сессией.
  const NavigationEntryId(this.value);

  /// Номер записи в пределах сессии, общий для всех сборок этого открытия.
  final int value;

  @override
  bool operator ==(Object other) =>
      other is NavigationEntryId && other.value == value;

  @override
  int get hashCode => value.hashCode;
}
