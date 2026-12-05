import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/widgetbook/components/progress_indicator/progress_fixture.dart';
import 'package:tournament_app/presentation/widgetbook/widgets/roster_row/roster_fixture.dart';
import 'package:tournament_app/presentation/widgetbook/visual_viewport.dart';
part 'package:tournament_app/presentation/widgetbook/foundation/motion/motion_progress_fixture.dart';

/// Показывает воспроизводимое состояние анимаций при заданных входных данных.
class MotionFixture extends StatelessWidget {
  /// Задаёт режим анимации и начальную видимость действия в строке состава.
  const MotionFixture({this.reduced = false, this.revealed = false, super.key});

  /// Включает режим уменьшенного движения в окружении примера.
  final bool reduced;

  /// Открывает действие удаления в строке состава при первом показе.
  final bool revealed;
  @override
  Widget build(BuildContext context) => MediaQuery(
    data: MediaQuery.of(context)
        .copyWith(size: VisualViewport.mobile.size, disableAnimations: reduced),
    child: RosterFixture(revealed: revealed),
  );
}
