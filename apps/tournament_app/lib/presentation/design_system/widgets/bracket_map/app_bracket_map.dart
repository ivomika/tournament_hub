import 'package:tournament_app/presentation/design_system/widgets/bracket_map/app_bracket_diagram.dart';
import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/widgets/bracket_node/app_bracket_node.dart';
import 'package:tournament_app/presentation/design_system/widgets/bracket_map/app_bracket_map_theme.dart';
export 'package:tournament_app/presentation/design_system/widgets/bracket_map/app_bracket_map_node.dart';
export 'package:tournament_app/presentation/design_system/widgets/bracket_map/app_bracket_map_label.dart';
export 'package:tournament_app/presentation/design_system/widgets/bracket_map/app_bracket_diagram.dart';
export 'package:tournament_app/presentation/design_system/widgets/bracket_map/app_bracket_point.dart';
export 'package:tournament_app/presentation/design_system/widgets/bracket_map/app_bracket_extent.dart';

/// Рисует карту матчей с линиями связей, панорамированием и масштабированием.
class AppBracketMap extends StatelessWidget {
  /// Принимает готовую схему и внешний контроллер преобразования полотна.
  const AppBracketMap({
    required this.diagram,
    required this.controller,
    super.key,
  });

  /// Готовые данные для отрисовки карты. Виджет вычисляет только её отображение.
  final AppBracketDiagram diagram;

  /// Внешний контроллер текущего масштаба и положения полотна.
  final TransformationController controller;

  @override
  Widget build(BuildContext context) {
    final appearance = AppBracketMapTheme.of(context);
    return ClipRect(
      child: InteractiveViewer(
        transformationController: controller,
        constrained: false,
        alignment: appearance.origin,
        minScale: appearance.minScale,
        maxScale: appearance.maxScale,
        child: CustomPaint(
          painter: _BracketPainter(diagram, appearance),
          child: SizedBox.fromSize(
            size: diagram.size.size,
            child: Stack(
              children: [
                for (final label in diagram.labels)
                  Positioned(
                    left: label.position.dx,
                    top: label.position.dy,
                    child: Text(label.text, style: appearance.label),
                  ),
                for (final node in diagram.nodes)
                  Positioned(
                    left: node.position.dx,
                    top: node.position.dy,
                    child: AppBracketNode(
                      label: node.label,
                      first: node.first,
                      second: node.second,
                      state: node.state,
                      onPressed: node.onPressed,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BracketPainter extends CustomPainter {
  const _BracketPainter(this.diagram, this.theme);
  final AppBracketDiagram diagram;
  final AppBracketMapTheme theme;

  @override
  void paint(Canvas canvas, Size size) {
    final dot = Paint()..color = theme.gridColor;
    for (
      var gridHorizontalOffset = theme.zero;
      gridHorizontalOffset < size.width;
      gridHorizontalOffset += theme.grid
    ) {
      for (
        var gridVerticalOffset = theme.zero;
        gridVerticalOffset < size.height;
        gridVerticalOffset += theme.grid
      ) {
        canvas.drawCircle(
          Offset(gridHorizontalOffset, gridVerticalOffset),
          theme.dot,
          dot,
        );
      }
    }
    final line = Paint()
      ..color = theme.edgeColor
      ..strokeWidth = theme.stroke
      ..style = PaintingStyle.stroke;
    for (final edge in diagram.edges) {
      if (edge.isEmpty) continue;
      final path = Path()..moveTo(edge.first.dx, edge.first.dy);
      for (final point in edge.skip(1)) {
        path.lineTo(point.dx, point.dy);
      }
      canvas.drawPath(path, line);
    }
  }

  @override
  bool shouldRepaint(_BracketPainter old) =>
      old.diagram != diagram || old.theme != theme;
}
