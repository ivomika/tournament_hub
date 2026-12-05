import 'package:flutter/material.dart';
import 'package:m3e_progress_indicator/m3e_progress_indicator.dart';
import 'package:tournament_app/presentation/design_system/components/progress_indicator/app_progress_indicator_theme.dart';

/// Показывает волнистый индикатор ожидания. При отключённых системных анимациях отображает статичное значение из темы.
class AppProgressIndicator extends StatelessWidget {
  /// Создаёт индикатор неопределённого ожидания с локализованным описанием.
  const AppProgressIndicator({required this.semanticLabel, super.key});

  /// Локализованное описание операции ожидания для программы чтения с экрана.
  final String semanticLabel;
  @override
  Widget build(BuildContext context) {
    final appearance = AppProgressIndicatorTheme.of(context);
    final reduced = MediaQuery.disableAnimationsOf(context);
    return Semantics(
      label: semanticLabel,
      child: ExcludeSemantics(
        child: SizedBox(
          width: appearance.metrics.width,
          height: appearance.metrics.height,
          child: TickerMode(
            enabled: !reduced,
            child: M3ELinearWavyProgressIndicator(
              key: ValueKey(reduced),
              value: reduced ? appearance.metrics.staticValue : null,
              width: appearance.metrics.width,
              height: appearance.metrics.height,
              gapSize: appearance.gap,
              stopSize: appearance.gap,
              color: appearance.color,
              backgroundColor: appearance.track,
              strokeWidth: appearance.metrics.strokeWidth,
              trackStrokeWidth: appearance.metrics.trackStrokeWidth,
              wavelength: appearance.metrics.wavelength,
              waveSpeed: appearance.metrics.waveSpeed,
            ),
          ),
        ),
      ),
    );
  }
}
