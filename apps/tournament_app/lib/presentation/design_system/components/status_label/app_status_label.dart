import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/components/status_label/app_status_label_theme.dart';
export 'package:tournament_app/presentation/design_system/components/status_label/app_status_label_theme.dart'
    show AppStatusKind, AppStatusTone;

/// Показывает типизированный статус с подписью и визуальным акцентом.
class AppStatusLabel extends StatelessWidget {
  /// Создаёт метку локализованного статуса с выбранной ролью и цветовым тоном.
  const AppStatusLabel({
    required this.text,
    this.textAlign,
    this.kind = AppStatusKind.live,
    this.tone = AppStatusTone.accent,
    super.key,
  });

  /// Подготовленная подпись статуса. Компонент не вычисляет её по типу.
  final String text;

  /// Переопределяет выравнивание текста для встроенных вариантов метки.
  final TextAlign? textAlign;

  /// Визуальный формат текущего события, итога или очков.
  final AppStatusKind kind;

  /// Тон метки, позволяющий обозначить нейтральный акцент или ошибку.
  final AppStatusTone tone;
  @override
  Widget build(BuildContext context) {
    final appearance = AppStatusLabelTheme.of(context, kind, tone);
    return kind == AppStatusKind.live
        ? SizedBox(
            width: appearance.fullWidth,
            child: Row(
              children: [
                SizedBox.square(
                  dimension: appearance.dot,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: appearance.color,
                      borderRadius: appearance.radius,
                    ),
                  ),
                ),
                SizedBox(width: appearance.gap),
                Flexible(child: Text(text, style: appearance.style)),
              ],
            ),
          )
        : Text(
            text,
            style: appearance.style,
            textAlign: textAlign,
            textHeightBehavior: appearance.heightBehavior,
          );
  }
}
