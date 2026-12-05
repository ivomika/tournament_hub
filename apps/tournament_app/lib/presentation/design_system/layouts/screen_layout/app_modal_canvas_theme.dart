import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/layouts/screen_layout/app_screen_layout_theme.dart';

/// Параметры оформления области модального представления поверх фонового экрана.
class AppModalCanvasTheme extends AppScreenLayoutTheme {
  /// Вычисляет высоту панели и цвет затемнения по теме и размеру окна.
  AppModalCanvasTheme.of(BuildContext context) : super.of(context) {
    scrim = Theme.of(context).colorScheme.scrim;
    maxHeight = MediaQuery.sizeOf(context).height - modalViewportInset;
  }

  /// Полупрозрачный цвет слоя, отделяющего модальное содержимое от фона.
  late final Color scrim;

  /// Предельная высота панели в логических пикселях.
  late final double maxHeight;
}
