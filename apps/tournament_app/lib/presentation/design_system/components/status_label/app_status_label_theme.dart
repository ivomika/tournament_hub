import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/typography/app_text_styles.dart';
import 'package:tournament_app/presentation/design_system/foundation/typography/app_type_roles.dart';
import 'package:tournament_app/presentation/design_system/foundation/typography/app_status_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/spacing/app_spacing.dart';
import 'package:tournament_app/presentation/design_system/foundation/shape/app_shape.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_select_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/layout/foundation_layout.dart';

/// Назначение метки, определяющее типографику и наличие индикатора.
enum AppStatusKind {
  /// Текущее событие с цветной точкой перед подписью.
  live,

  /// Компактная подпись результата.
  outcome,

  /// Встроенная подпись очков.
  points,
}

/// Цветовая роль подписи и индикатора метки.
enum AppStatusTone {
  /// Обычный акцент из палитры дизайн-системы.
  accent,

  /// Сигнальный тон ошибки.
  error,
}

/// Цвет, типографика и размеры для визуального формата метки статуса.
class AppStatusLabelTheme {
  /// Подбирает оформление по виду статуса и тону из темы приложения.
  AppStatusLabelTheme.of(
    BuildContext context,
    AppStatusKind kind,
    AppStatusTone tone,
  ) {
    final runtimeTheme = Theme.of(context),
        runtimeSpacing = runtimeTheme.extension<AppSpacing>()!,
        roles = runtimeTheme.extension<AppTypeRoles>()!,
        styles = AppTextStyles(runtimeTheme);
    color = tone == AppStatusTone.error
        ? runtimeTheme.colorScheme.error
        : runtimeTheme.colorScheme.primary;
    dot = runtimeSpacing.space8;
    gap = runtimeSpacing.space8;
    radius = runtimeTheme.extension<AppShape>()!.pill;
    fullWidth = runtimeTheme.extension<FoundationLayout>()!.fullWidth;
    style = roles.interfaceStyle(
      styles.caption.copyWith(
        color: color,
        height: kind == AppStatusKind.live
            ? styles.caption.height
            : styles.compactHeader.height,
        fontWeight: _resolveWeight(kind, runtimeTheme, styles),
      ),
    );
    heightBehavior = kind == AppStatusKind.live
        ? null
        : runtimeTheme.extension<AppStatusMetrics>()!.inlineHeightBehavior;
  }
  static FontWeight? _resolveWeight(
    AppStatusKind kind,
    ThemeData theme,
    AppTextStyles styles,
  ) {
    if (kind == AppStatusKind.outcome) {
      return theme.extension<AppSelectMetrics>()!.optionWeight;
    }
    if (kind == AppStatusKind.points) {
      return theme.textTheme.labelLarge!.fontWeight;
    }
    return styles.caption.fontWeight;
  }

  /// Цвет подписи и точки индикатора в активном варианте.
  late final Color color;

  /// Диаметр точки перед подписью текущего события.
  late final double dot;

  /// Расстояние между точкой и подписью.
  late final double gap;

  /// Ограничение, при котором элемент занимает всю доступную ширину.
  late final double fullWidth;

  /// Скругления внешних углов элемента.
  late final BorderRadius radius;

  /// Типографика метки с начертанием, соответствующим её назначению.
  late final TextStyle style;

  /// Управляет высотой встроенной строки. При null оставляет обычную высоту текста.
  late final TextHeightBehavior? heightBehavior;
}
