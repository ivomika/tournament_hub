import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/components/stage_progress/app_stage_progress_theme.dart';

/// Показывает последовательность этапов как ряд подсвеченных и приглушённых сегментов.
class AppStageProgress extends StatelessWidget {
  /// Создаёт сегмент для каждого элемента последовательности.
  const AppStageProgress({required this.highlights, super.key});

  /// Флаги подсветки в порядке этапов. Истина выделяет соответствующий сегмент.
  final List<bool> highlights;
  @override
  Widget build(BuildContext context) {
    final appearance = AppStageProgressTheme.of(context);
    return ExcludeSemantics(
      child: Row(
        children: [
          for (final (index, highlight) in highlights.indexed) ...[
            if (index > 0) SizedBox(width: appearance.gap),
            Expanded(
              child: SizedBox(
                height: appearance.height,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: highlight ? appearance.current : appearance.upcoming,
                    borderRadius: appearance.radius,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
