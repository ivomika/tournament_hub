import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/widgets/bracket_map/app_bracket_point.dart';

/// Подпись области, привязанная к точке полотна.
@immutable
class AppBracketMapLabel {
  /// Размещает подпись в заданной точке полотна.
  const AppBracketMapLabel(this.position, this.text);

  /// Позиция элемента в локальных координатах полотна.
  final AppBracketPoint position;

  /// Текст, который выводится пользователю.
  final String text;
}
