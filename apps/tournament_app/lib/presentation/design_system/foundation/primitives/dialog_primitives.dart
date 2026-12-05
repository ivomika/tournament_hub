/// Базовые значения геометрии диалогов, из которых собираются токены темы.
abstract final class DialogPrimitives {
  /// Ограничивающий отступ для широкого режима.
  static const desktopInset = 28.0;

  /// Ширина верхней границы в логических пикселях.
  static const maxWidth = 420.0;

  /// Множитель высоты строки для заголовка в мобильной раскладке.
  static const mobileTitleLine = 1.35;

  /// Множитель высоты строки для заголовка в широкой раскладке.
  static const desktopTitleLine = 1.3;

  /// Размер заголовка в широкой раскладке для компоновки и отображения.
  static const desktopTitleSize = 22.0;
}
