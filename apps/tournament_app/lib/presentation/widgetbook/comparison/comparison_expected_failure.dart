part of 'package:tournament_app/presentation/widgetbook/comparison/comparison_spec.dart';

/// Обозначает известное допустимое расхождение при сравнении.
class ComparisonExpectedFailure {
  /// Создаёт воспроизводимый образец этого каталога для визуального сценария.
  const ComparisonExpectedFailure({
    required this.controlId,
    required this.property,
  });

  /// Идентификатор измеряемого элемента в сценарии сравнения.
  final String controlId;

  /// Измеряемое свойство между браузерным и Flutter-образцами.
  final String property;

  /// Преобразует описание сравнения в данные для внешнего инструмента проверки.
  Map<String, Object?> toJson() => {'control': controlId, 'property': property};
}
