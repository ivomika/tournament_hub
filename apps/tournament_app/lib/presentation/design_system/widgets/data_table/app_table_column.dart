/// Определяет край, по которому выравниваются данные колонки.
enum AppTableAlignment {
  /// Выравнивание к началу строки в текущем направлении текста.
  leading,

  /// Выравнивание к концу строки в текущем направлении текста.
  trailing,
}

/// Определение колонки для выравнивания данных и озвучивания заголовка.
class AppTableColumn {
  /// Создаёт описание выравнивания, заголовка и семантики столбца.
  const AppTableColumn({
    required this.label,
    this.alignment = AppTableAlignment.leading,
    this.semanticLabel,
  });

  /// Текст заголовка колонки в таблице.
  final String label;

  /// Выравнивание значений и заголовка текущего столбца.
  final AppTableAlignment alignment;

  /// Отдельная подпись для экранного диктора. При null используется заголовок.
  final String? semanticLabel;
}
