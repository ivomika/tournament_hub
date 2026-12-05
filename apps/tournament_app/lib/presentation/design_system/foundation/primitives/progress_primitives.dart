/// Базовые значения геометрии индикатора прогресса, из которых собираются токены темы.
abstract final class ProgressPrimitives {
  /// Высота области отрисовки.
  static const height = 10.0;

  /// Ширина области, в пределах которой рисуется элемент.
  static const width = 240.0;

  /// Ширина линии в логических пикселях.
  static const strokeWidth = 4.0;

  /// Ширина штриха дорожки индикатора в логических пикселях.
  static const trackStrokeWidth = 4.0;

  /// Длина периода волны в логических пикселях.
  static const wavelength = 20.0;

  /// Скорость перемещения фазы волны.
  static const waveSpeed = 10.0;

  /// Опорное положение индикатора в статическом состоянии.
  static const staticValue = .6;
}
