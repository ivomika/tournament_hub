import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/widgets/bracket_map/app_bracket_map_node.dart';
import 'package:tournament_app/presentation/design_system/widgets/bracket_map/app_bracket_map_label.dart';
import 'package:tournament_app/presentation/design_system/widgets/bracket_map/app_bracket_point.dart';
import 'package:tournament_app/presentation/design_system/widgets/bracket_map/app_bracket_extent.dart';

/// Неизменяемый снимок геометрии сетки с матчами, линиями и подписями.
@immutable
class AppBracketDiagram {
  /// Фиксирует размеры и создаёт неизменяемые списки элементов полотна.
  AppBracketDiagram({
    required this.size,
    required List<AppBracketMapNode> nodes,
    required List<List<AppBracketPoint>> edges,
    required List<AppBracketMapLabel> labels,
  }) : nodes = List.unmodifiable(nodes),
       edges = List.unmodifiable(edges.map(List<AppBracketPoint>.unmodifiable)),
       labels = List.unmodifiable(labels);

  /// Полные размеры полотна, включая все группы матчей.
  final AppBracketExtent size;

  /// Карточки матчей и их позиции в координатах полотна.
  final List<AppBracketMapNode> nodes;

  /// Ломаные линии соединений. Каждая линия задана последовательностью точек.
  final List<List<AppBracketPoint>> edges;

  /// Подписи областей полотна и их позиции.
  final List<AppBracketMapLabel> labels;
}
