import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/widgetbook/visual_viewport.dart';

part 'package:tournament_app/presentation/widgetbook/comparison/comparison_control.dart';
part 'package:tournament_app/presentation/widgetbook/comparison/comparison_scenario.dart';
part 'package:tournament_app/presentation/widgetbook/comparison/comparison_expected_failure.dart';

/// Геометрические и визуальные свойства, которые можно измерить в обеих реализациях.
enum ComparisonProperty {
  /// Прямоугольник элемента: положение верхнего левого угла, ширина и высота.
  rect,

  /// Координаты центра прямоугольника элемента.
  center,

  /// Ширина измеряемого элемента.
  width,

  /// Высота измеряемого элемента.
  height,

  /// Геометрический размер соответствующей части компонента в логических пикселях.
  fontSize,

  /// Насыщенность шрифта текста.
  fontWeight,

  /// Геометрический размер соответствующей части компонента в логических пикселях.
  lineHeight,

  /// Цвет текста либо переднего плана измеряемого элемента.
  color,

  /// Цвет поверхности измеряемого элемента.
  background,

  /// Радиус скругления углов измеряемого элемента.
  radius,

  /// Геометрический размер соответствующей части компонента в логических пикселях.
  borderWidth,

  /// Цветовой токен темы для соответствующей части компонента.
  borderColor,

  /// Вертикальная координата базовой линии текста.
  baseline,

  /// Геометрический размер соответствующей части компонента в логических пикселях.
  strokeWidth,

  /// Непрозрачность измеряемого элемента в диапазоне от 0 до 1.
  opacity,
}

/// Псевдоэлементы CSS для измерений частей HTML-компонента.
enum ComparisonPseudo {
  /// Измеряет CSS-псевдоэлемент ::before.
  before,

  /// Измеряет CSS-псевдоэлемент ::after.
  after,
}

/// Объединяет визуальные состояния и допуски сравнения одного компонента.
class ComparisonSpec {
  /// Создаёт воспроизводимый образец этого каталога для визуального сценария.
  const ComparisonSpec({
    required this.component,
    required this.title,
    required this.scenarios,
    this.geometryTolerance = 0.25,
    this.baselineTolerance = 0.5,
    this.goldenDirectory,
  });

  /// Путь к каталогу Flutter-эталонов относительно приложения. При null используется стандартный путь.
  final String? goldenDirectory;

  /// Стабильный идентификатор компонента в каталоге сравнения.
  final String component;

  /// Читаемое название компонента в манифесте сравнения.
  final String title;

  /// Состояния и размеры окна, проверяемые для этого компонента.
  final List<ComparisonScenario> scenarios;

  /// Допустимое расхождение геометрии в логических пикселях по умолчанию.
  final double geometryTolerance;

  /// Допустимое расхождение базовой линии текста в логических пикселях по умолчанию.
  final double baselineTolerance;

  /// Преобразует описание сравнения в данные для внешнего инструмента проверки.
  Map<String, Object?> toJson() => {
    'version': 1,
    'component': component,
    'title': title,
    'source': {'url': 'http://127.0.0.1:8094/ui-kit.html'},
    'tolerances': {
      'geometry': geometryTolerance,
      'typography': 0.05,
      'baseline': baselineTolerance,
    },
    'scenarios': scenarios.map((scenario) => scenario.toJson()).toList(),
  };
}
