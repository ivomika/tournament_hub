import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/spacing/app_spacing.dart';
import 'package:tournament_app/presentation/design_system/foundation/typography/app_text_styles.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_field_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/icons/app_glyph.dart';

/// Смысловая роль уведомления, от которой зависит оформление.
enum AppNoticeKind {
  /// Информационное сообщение без признака ошибки.
  information,

  /// Ошибка выполнения действия, показанная отдельным уведомлением.
  operationError,

  /// Ошибка, показанная рядом с соответствующим содержимым.
  inlineError,
}

/// Цвет, типографика и иконка сообщения для выбранной роли.
class AppNoticeTheme {
  /// Вычисляет оформление информационного уведомления или ошибки из общей темы.
  AppNoticeTheme.of(BuildContext context, AppNoticeKind kind) {
    final runtimeTheme = Theme.of(context);
    error = kind != AppNoticeKind.information;
    color = error
        ? runtimeTheme.colorScheme.error
        : runtimeTheme.colorScheme.onSurfaceVariant;
    style = AppTextStyles(runtimeTheme).caption.copyWith(color: color);
    gap = runtimeTheme.extension<AppSpacing>()!.space8;
    start = runtimeTheme.extension<AppFieldMetrics>()!.start;
    glyph = error ? AppGlyph.alert : AppGlyph.info;
  }

  /// Указывает, что вариант уведомления использует оформление ошибки.
  late final bool error;

  /// Цвет текста и иконки сообщения согласно его роли.
  late final Color color;

  /// Типографика сообщения, сохраняющая цвет его роли.
  late final TextStyle style;

  /// Расстояние между иконкой и текстом уведомления.
  late final double gap;

  /// Выравнивание у начала поперечной оси.
  late final CrossAxisAlignment start;

  /// Символ из набора иконок дизайн-системы.
  late final AppGlyph glyph;
}
