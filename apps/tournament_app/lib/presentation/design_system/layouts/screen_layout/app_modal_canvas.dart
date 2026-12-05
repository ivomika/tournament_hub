import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/layouts/screen_layout/app_modal_canvas_theme.dart';
import 'package:tournament_app/presentation/design_system/layouts/screen_layout/app_screen_canvas.dart';

/// Располагает модальное содержимое поверх фонового экрана.
class AppModalCanvas extends StatelessWidget {
  /// Принимает модальное содержимое и необязательный фон для центрированного или нижнего размещения.
  const AppModalCanvas({
    required this.child,
    this.underlay,
    this.sheet = false,
    this.theme,
    super.key,
  });

  /// Содержимое, которое размещается в этой области.
  final Widget child;

  /// Необязательный экран позади модального содержимого.
  final Widget? underlay;

  /// Использует нижнюю панель вместо центрированного модального размещения.
  final bool sheet;

  /// Явная тема для подмены стандартных значений из контекста. При null тема вычисляется из текущего контекста.
  final AppModalCanvasTheme? theme;

  @override
  Widget build(BuildContext context) {
    final appearance = theme ?? AppModalCanvasTheme.of(context);
    return Scaffold(
      backgroundColor: appearance.background,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: ExcludeSemantics(
                child: ExcludeFocus(
                  child: IgnorePointer(
                    child: AppScreenCanvas(
                      child: underlay ?? const SizedBox.shrink(),
                    ),
                  ),
                ),
              ),
            ),
            Positioned.fill(child: ColoredBox(color: appearance.scrim)),
            FocusScope(
              autofocus: true,
              child: Align(
                alignment: sheet && !appearance.desktop
                    ? appearance.bottomAlign
                    : appearance.centerAlign,
                child: Padding(
                  padding: sheet && !appearance.desktop
                      ? EdgeInsets.all(appearance.zero)
                      : appearance.inset,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: sheet
                          ? appearance.modalSheetWidth
                          : appearance.fullWidth,
                      maxHeight: appearance.maxHeight,
                    ),
                    child: SingleChildScrollView(child: child),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
