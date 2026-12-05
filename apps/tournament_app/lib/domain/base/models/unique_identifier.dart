/// Идентификатор общего назначения. Равенство определяется точным значением строки.
final class UniqueIdentifier {
  /// Принимает исходное значение без нормализации.
  /// Бросает [ArgumentError], если строка состоит только из пробелов или пуста.
  UniqueIdentifier(this.value) {
    if (value.trim().isEmpty) throw ArgumentError.value(value, 'value');
  }

  /// Исходное представление идентификатора с сохранением регистра и пробелов.
  final String value;

  @override
  bool operator ==(Object other) =>
      other is UniqueIdentifier && other.value == value;

  @override
  int get hashCode => value.hashCode;
}
