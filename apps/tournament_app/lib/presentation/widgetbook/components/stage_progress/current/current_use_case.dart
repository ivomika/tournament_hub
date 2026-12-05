import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/components/component_preview.dart';
import 'package:tournament_app/presentation/design_system/components/stage_progress/app_stage_progress.dart';

/// Публикует в Widgetbook демонстрационный образец на текущем этапе.
final stageProgressCurrentUseCase = WidgetbookUseCase(
  name: 'current',
  builder: StageProgressCurrentUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние индикатора этапов.
abstract final class StageProgressCurrentUseCase {
  /// Создаёт экземпляр индикатора этапов для предпросмотра.
  static Widget build(BuildContext context) => const ComponentPreview(
    padded: true,
    child: AppStageProgress(highlights: [false, true, false, false]),
  );
}
