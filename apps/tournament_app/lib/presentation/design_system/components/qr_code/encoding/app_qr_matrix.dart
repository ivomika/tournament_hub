/// Неизменяемый снимок двоичных модулей QR-кода для отрисовки. Типы кодировщика остаются внутри адаптера.
class AppQrMatrix {
  /// Копирует переданные строки. Для отрисовки ожидается квадратная матрица.
  AppQrMatrix(List<List<bool>> rows)
    : modules = List.unmodifiable(rows.map(List<bool>.unmodifiable));

  /// Неизменяемые строки матрицы. Истина обозначает закрашенный модуль.
  final List<List<bool>> modules;
}
