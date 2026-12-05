/// Идентификатор турнира. Два идентификатора равны при точном совпадении строк.
final class TournamentId {
  /// Принимает непустое значение без нормализации.
  /// Бросает [ArgumentError] для пустой или состоящей из пробелов строки.
  TournamentId(this.value) {
    if (value.trim().isEmpty) throw ArgumentError.value(value, 'value');
  }

  /// Строковое представление идентификатора с сохранением регистра и пробелов.
  final String value;

  @override
  bool operator ==(Object other) =>
      other is TournamentId && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}
