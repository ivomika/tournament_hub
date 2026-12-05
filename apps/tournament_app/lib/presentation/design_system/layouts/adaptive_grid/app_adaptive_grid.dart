import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/layouts/adaptive_grid/app_adaptive_grid_theme.dart';

/// Раскладывает элементы по заданному числу колонок с переносом на следующую строку.
class AppAdaptiveGrid extends StatelessWidget {
  /// Принимает число колонок больше нуля и виджеты в порядке отображения.
  const AppAdaptiveGrid({
    required this.columns,
    required this.children,
    super.key,
  });

  /// Число колонок, которое передаёт вызывающая раскладка. Должно быть больше нуля.
  final int columns;

  /// Элементы сетки в порядке обхода от начала строки.
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: _layout);
  Widget _layout(BuildContext context, BoxConstraints constraints) {
    final appearance = AppAdaptiveGridTheme.of(
      context,
      columns,
      constraints.maxWidth,
    );
    return Wrap(
      spacing: appearance.gap,
      runSpacing: appearance.gap,
      children: [
        for (final child in children)
          SizedBox(width: appearance.width, child: child),
      ],
    );
  }
}
