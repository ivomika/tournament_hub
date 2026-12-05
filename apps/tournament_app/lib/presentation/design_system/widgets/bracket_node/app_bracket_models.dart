/// Определяет акцент и содержимое карточки согласно этапу матча.
enum AppBracketState {
  /// Матч уже можно показать с доступным составом.
  ready,

  /// Выделенный матч, который проходит сейчас.
  current,

  /// Матч ожидает заполнения или начала.
  pending,
}

/// Общий контракт слота матча: назначенный участник или место ожидания.
sealed class AppBracketSlot {
  /// Общий конструктор для назначенного и свободного слотов.
  const AppBracketSlot();
}

/// Показывает имя и текстовый аватар назначенного участника.
class AppBracketParticipant extends AppBracketSlot {
  /// Создаёт заполненный слот с основной подписью, уточнением и инициалами.
  const AppBracketParticipant({
    required this.primary,
    required this.secondary,
    required this.initials,
  });

  /// Основное отображаемое имя или значение.
  final String primary;

  /// Дополнительная подпись под основным именем.
  final String secondary;

  /// Инициалы для текстового аватара.
  final String initials;
}

/// Описывает подпись незаполненного места в матче.
class AppBracketPlaceholder extends AppBracketSlot {
  /// Отображает переданный текст в слоте без участника.
  const AppBracketPlaceholder(this.text);

  /// Текст, который выводится пользователю.
  final String text;
}
