import 'package:flutter/foundation.dart';

/// Доступное из блока турнира действие с локализованной подписью.
class TournamentAction {
  /// Создаёт вариант экрана текущего турнира с заданными значениями.
  const TournamentAction({required this.label, required this.onPressed});

  /// Видимая подпись элемента, подготовленная вызывающей стороной.
  final String label;

  /// Действие по нажатию. При null элемент не выполняет действие.
  final VoidCallback? onPressed;
}
