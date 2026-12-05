part of 'package:tournament_app/presentation/widgetbook/comparison/comparison_spec.dart';

/// Фиксирует окружение и подготовку одного воспроизводимого состояния.
class ComparisonScenario {
  /// Создаёт воспроизводимый образец этого каталога для визуального сценария.
  const ComparisonScenario({
    required this.id,
    required this.title,
    required this.viewport,
    required this.webSelector,
    required this.builder,
    required this.controls,
    this.captureSize,
    this.capturePadding = 0,
    this.note,
    this.goldenId,
    this.webClass,
    this.webOpenSelector,
    this.webText,
    this.freezeMilliseconds = 0,
    this.theme,
    this.expectedFailure,
  });

  /// Стабильный идентификатор, связывающий описание с измерениями сценария.
  final String id;

  /// Заголовок, переданный вызывающей стороной для текущего представления.
  final String title;

  /// Эталонный размер окна, для которого строится этот вариант.
  final VisualViewport viewport;

  /// Размер области захвата в логических пикселях. При null используется viewport.
  final Size? captureSize;

  /// Размер элемента в логических пикселях либо вариант размера компонента.
  Size get size => captureSize ?? viewport.size;

  /// CSS-селектор исходного элемента в HTML-прототипе.
  final String webSelector;

  /// Строит детерминированный визуальный вариант на заданном окружении.
  final WidgetBuilder builder;

  /// Контрольные элементы сценария. Каждый задаёт, что сравнивать между Flutter и HTML.
  final List<ComparisonControl> controls;

  /// Локальная тема, с которой строится этот вариант.
  final ThemeData Function(ThemeData)? theme;

  /// Известное допустимое расхождение для указанного сценария сравнения.
  final ComparisonExpectedFailure? expectedFailure;

  /// Идентификатор файла эталона этого состояния.
  final String? goldenId;

  /// Отступ вокруг визуального образца при захвате.
  final double capturePadding;

  /// Дополнительная поясняющая строка рядом с основными данными.
  final String? note;

  /// CSS-класс, добавляемый к прототипу при подготовке состояния.
  final String? webClass;

  /// CSS-селектор действия, открывающего исходное состояние перед снимком.
  final String? webOpenSelector;

  /// Текстовый фильтр исходного элемента в браузере.
  final String? webText;

  /// Момент остановки анимации в миллисекундах для воспроизводимого снимка.
  final int freezeMilliseconds;

  /// Преобразует описание сравнения в данные для внешнего инструмента проверки.
  Map<String, Object?> toJson() => {
    'id': id,
    'title': title,
    'viewport': {'width': size.width, 'height': size.height, 'dpr': 1},
    'webSelector': webSelector,
    'controls': controls.map((control) => control.toJson()).toList(),
    'capturePadding': capturePadding,
    if (note != null) 'note': note,
    if (expectedFailure != null) 'expectedFailure': expectedFailure!.toJson(),
    if (goldenId != null) 'goldenId': goldenId,
    'freezeMilliseconds': freezeMilliseconds,
    if (webClass != null) 'webClass': webClass,
    if (webOpenSelector != null) 'webOpenSelector': webOpenSelector,
    if (webText != null) 'webText': webText,
  };
}
