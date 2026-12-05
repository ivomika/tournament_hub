import 'package:flutter/foundation.dart';
import 'package:tournament_app/presentation/design_system/widgets/bracket_map/app_bracket_map.dart';

/// Содержимое турнирной сетки и текущий вид её элементов управления.
@immutable
sealed class BracketScreenState {
  /// Создаёт неизменяемый снимок данных экрана турнирной сетки.
  const factory BracketScreenState({
    required AppBracketDiagram diagram,
    required String zoomLabel,
    required bool controlsExpanded,
    required String detail,
  }) = _BracketScreenState;

  const BracketScreenState._({
    required this.diagram,
    required this.zoomLabel,
    required this.controlsExpanded,
    required this.detail,
  });

  /// Данные узлов, рёбер и подписей турнирной сетки.
  final AppBracketDiagram diagram;

  /// Текущее значение масштаба, уже подготовленное для вывода.
  final String zoomLabel;

  /// Текст под схемой, поясняющий выбранную область. Пустая строка скрывает подпись.
  final String detail;

  /// Показывает панель управления масштабом и положением сетки.
  final bool controlsExpanded;
}

final class _BracketScreenState extends BracketScreenState {
  const _BracketScreenState({
    required super.diagram,
    required super.zoomLabel,
    required super.controlsExpanded,
    required super.detail,
  }) : super._();
}
