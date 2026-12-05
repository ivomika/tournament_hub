import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/spacing/app_spacing.dart';
import 'package:tournament_app/presentation/design_system/foundation/shape/app_shape.dart';
import 'package:tournament_app/presentation/design_system/foundation/typography/app_text_styles.dart';
import 'package:tournament_app/presentation/design_system/foundation/typography/app_type_roles.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_responsive.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_dialog_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_control_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_field_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/borders/app_border_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/elevation/app_elevation.dart';

/// Параметры оформления диалога с явными действиями подтверждения и отмены.
class AppDialogTheme {
  /// Подбирает фон, рамку, высоту действий и типографику под текущую тему окна.
  AppDialogTheme.of(BuildContext context) {
    final runtimeTheme = Theme.of(context),
        runtimeSpacing = runtimeTheme.extension<AppSpacing>()!,
        runtimeResponsive = runtimeTheme.extension<AppResponsive>()!,
        runtimeDialogMetrics = runtimeTheme.extension<AppDialogMetrics>()!,
        runtimeControlMetrics = runtimeTheme.extension<AppControlMetrics>()!,
        runtimeBorderMetrics = runtimeTheme.extension<AppBorderMetrics>()!,
        shape = runtimeTheme.extension<AppShape>()!,
        roles = runtimeTheme.extension<AppTypeRoles>()!,
        styles = AppTextStyles(runtimeTheme),
        desktop =
            MediaQuery.sizeOf(context).width >
            runtimeResponsive.mobileToDesktopWidth;
    maxWidth = runtimeDialogMetrics.maxWidth;
    gap = runtimeSpacing.space16;
    actionGap = runtimeSpacing.space8;
    borderWidth = desktop
        ? runtimeBorderMetrics.hairline
        : runtimeSpacing.space0;
    borderColor = runtimeTheme.colorScheme.outlineVariant;
    border = desktop
        ? Border.all(color: borderColor, width: borderWidth)
        : null;
    background = runtimeTheme.colorScheme.surface;
    radius = desktop ? shape.surface : shape.panel;
    padding = EdgeInsets.all(
      desktop
          ? runtimeDialogMetrics.desktopInset + runtimeBorderMetrics.hairline
          : runtimeSpacing.space24,
    );
    shadows = desktop ? [runtimeTheme.extension<AppElevation>()!.dialog] : [];
    stretch = runtimeTheme.extension<AppFieldMetrics>()!.stretch;
    titleStyle = roles.interfaceStyle(
      runtimeTheme.textTheme.bodyMedium!.copyWith(
        fontSize: desktop
            ? runtimeDialogMetrics.desktopTitleSize
            : runtimeTheme.textTheme.bodyMedium!.fontSize,
        fontWeight: runtimeTheme.textTheme.labelLarge!.fontWeight,
        height: desktop
            ? runtimeDialogMetrics.desktopTitleLine
            : runtimeDialogMetrics.mobileTitleLine,
        color: runtimeTheme.colorScheme.onSurface,
      ),
    );
    bodyStyle = roles.interfaceStyle(
      styles.label.copyWith(
        fontWeight: runtimeControlMetrics.regularWeight,
        color: runtimeTheme.colorScheme.onSurfaceVariant,
      ),
    );
  }

  /// Предельная ширина содержимого в логических пикселях.
  late final double maxWidth;

  /// Основной интервал между соседними элементами композиции.
  late final double gap;

  /// Интервал между кнопками подтверждения и отмены.
  late final double actionGap;

  /// Толщина линии границы в логических пикселях.
  late final double borderWidth;

  /// Цвет видимой границы поверхности.
  late final Color borderColor;

  /// Цвет фона основной поверхности.
  late final Color background;

  /// Рамка поверхности. При null поверхность рисуется без рамки.
  late final Border? border;

  /// Скругление углов поверхности.
  late final BorderRadius radius;

  /// Внутренние отступы между содержимым и краями поверхности.
  late final EdgeInsets padding;

  /// Слои теней, отделяющие поверхность от окружающего фона.
  late final List<BoxShadow> shadows;

  /// Выравнивание с заполнением доступной ширины или высоты поперечной оси.
  late final CrossAxisAlignment stretch;

  /// Стиль основного заголовка с учётом темы.
  late final TextStyle titleStyle;

  /// Стиль поясняющего текста в содержимом.
  late final TextStyle bodyStyle;
}
