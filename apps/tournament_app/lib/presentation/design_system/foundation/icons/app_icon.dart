import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/icons/app_glyph.dart';
import 'package:tournament_app/presentation/design_system/foundation/icons/app_icon_theme.dart';

/// Выводит иконку из набора приложения в размере и цветовой роли темы.
class AppIcon extends StatelessWidget {
  /// Создаёт элемент с переданными настройками отображения.
  const AppIcon(
    this.glyph, {
    this.size = AppIconSize.standard,
    this.tone = AppIconTone.primary,
    this.color,
    this.semanticLabel,
    super.key,
  });

  /// Идентификатор рисунка из набора иконок приложения.
  final AppGlyph glyph;

  /// Размер области отрисовки иконки, определённый её ролью.
  final AppIconSize size;

  /// Семантическая цветовая роль иконки внутри текущей темы.
  final AppIconTone tone;

  /// Цвет текущего образца или рисуемого элемента.
  final Color? color;

  /// Текстовая метка для технологий доступности, когда у иконки есть собственный смысл.
  final String? semanticLabel;
  @override
  Widget build(BuildContext context) {
    final theme = AppIconTheme.of(context, size, tone);
    return Semantics(
      label: semanticLabel,
      image: semanticLabel != null,
      excludeSemantics: true,
      child: CustomPaint(
        size: Size.square(theme.extent),
        painter: _GlyphPainter(
          glyph,
          theme,
          color ?? theme.color,
          Directionality.of(context) == TextDirection.rtl && glyph.directional,
        ),
      ),
    );
  }
}

class _GlyphPainter extends CustomPainter {
  const _GlyphPainter(this.glyph, this.theme, this.color, this.mirror);
  final AppGlyph glyph;
  final AppIconTheme theme;
  final Color color;
  final bool mirror;
  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / theme.grid, size.height / theme.grid);
    if (mirror) {
      canvas.translate(theme.grid, 0);
      canvas.scale(-1, 1);
    }
    canvas.drawPath(
      glyph.path(),
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = theme.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(covariant _GlyphPainter old) =>
      old.glyph != glyph ||
      old.theme != theme ||
      old.color != color ||
      old.mirror != mirror;
}
