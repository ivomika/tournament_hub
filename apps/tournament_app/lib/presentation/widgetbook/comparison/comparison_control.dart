part of 'package:tournament_app/presentation/widgetbook/comparison/comparison_spec.dart';

/// Описывает способ поиска и измерения элемента в двух реализациях.
class ComparisonControl {
  /// Создаёт воспроизводимый образец этого каталога для визуального сценария.
  const ComparisonControl.type({
    required this.id,
    required this.webSelector,
    required Type type,
    this.withinType,
    required this.properties,
    this.index = 0,
    this.geometryTolerance,
    this.baselineTolerance,
    this.textRange = false,
    this.webPseudo,
  }) : widgetType = type,
       text = null;

  /// Создаёт воспроизводимый образец этого каталога для визуального сценария.
  const ComparisonControl.text({
    required this.id,
    required this.webSelector,
    required String value,
    this.withinType,
    required this.properties,
    this.index = 0,
    this.geometryTolerance,
    this.baselineTolerance,
    this.textRange = false,
    this.webPseudo,
  }) : text = value,
       widgetType = null;

  /// Стабильный идентификатор, связывающий описание с измерениями сценария.
  final String id;

  /// CSS-селектор исходного элемента в HTML-прототипе.
  final String webSelector;

  /// Тип Flutter-виджета, ограничивающий поиск измеряемого элемента.
  final Type? widgetType;

  /// Тип Flutter-виджета, ограничивающий поиск измеряемого элемента.
  final Type? withinType;

  /// Текст для вывода в данном элементе.
  final String? text;

  /// Позиция нужного элемента в выдаче при нескольких совпадениях.
  final int index;

  /// Свойства, которые проверяются в сравнении.
  final List<ComparisonProperty> properties;

  /// Допустимое расхождение измерения в логических пикселях. При null используется допуск сценария.
  final double? geometryTolerance;

  /// Допустимое расхождение измерения в логических пикселях. При null используется допуск сценария.
  final double? baselineTolerance;

  /// Измеряет прямоугольник текста, а не внешние границы элемента.
  final bool textRange;

  /// Псевдоэлемент прототипа, участвующий в сравнении. При null используется исходный элемент.
  final ComparisonPseudo? webPseudo;

  /// Преобразует описание сравнения в данные для внешнего инструмента проверки.
  Map<String, Object?> toJson() => {
    'id': id,
    'webSelector': webSelector,
    'properties': properties.map((property) => property.name).toList(),
    'textRange': textRange,
    if (webPseudo != null) 'webPseudo': '::${webPseudo!.name}',
    if (geometryTolerance != null || baselineTolerance != null)
      'tolerances': {
        if (geometryTolerance != null) 'geometry': geometryTolerance,
        if (baselineTolerance != null) 'baseline': baselineTolerance,
      },
  };
}
