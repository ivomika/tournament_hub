import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/spacing/app_spacing.dart';
import 'package:tournament_app/presentation/design_system/foundation/typography/app_text_styles.dart';
import 'package:tournament_app/presentation/design_system/foundation/typography/app_type_roles.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_responsive.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_select_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_field_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_control_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/borders/app_border_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/shape/app_shape.dart';

/// Параметры оформления раскрывающейся секции с состоянием, передаваемым снаружи.
class AppDisclosureTheme {
  /// Получает стили заголовка, отступы раскрытия и метрики клавиатурного фокуса.
  AppDisclosureTheme.of(BuildContext context) {
    final runtimeTheme = Theme.of(context),
        runtimeSpacing = runtimeTheme.extension<AppSpacing>()!,
        runtimeResponsive = runtimeTheme.extension<AppResponsive>()!,
        runtimeControlMetrics = runtimeTheme.extension<AppControlMetrics>()!,
        runtimeBorderMetrics = runtimeTheme.extension<AppBorderMetrics>()!,
        styles = AppTextStyles(runtimeTheme);
    final desktop =
        MediaQuery.sizeOf(context).width >
        runtimeResponsive.mobileToDesktopWidth;
    titleStyle = runtimeTheme.extension<AppTypeRoles>()!.interfaceStyle(
      styles.compactHeader.copyWith(
        fontWeight: runtimeTheme.extension<AppSelectMetrics>()!.optionWeight,
        color: runtimeTheme.colorScheme.onSurfaceVariant,
      ),
    );
    bodyStyle = styles.caption.copyWith(
      color: runtimeTheme.colorScheme.onSurfaceVariant,
    );
    padding = EdgeInsets.symmetric(
      horizontal: desktop ? runtimeSpacing.space4 : runtimeSpacing.space0,
    );
    bodyPadding = EdgeInsets.only(
      top: runtimeSpacing.space8,
      bottom: runtimeSpacing.space16,
    );
    buttonPadding = EdgeInsets.all(runtimeSpacing.space0);
    minSize = Size(runtimeSpacing.space0, runtimeResponsive.touchControlHeight);
    gap = runtimeSpacing.space16;
    turns = runtimeTheme.extension<AppSelectMetrics>()!.chevronTurns;
    stretch = runtimeTheme.extension<AppFieldMetrics>()!.stretch;
    transparent = runtimeControlMetrics.transparent;
    focusWidth = runtimeBorderMetrics.highContrastFocus;
    focusOffset = runtimeSpacing.space4 * runtimeControlMetrics.half;
    focusColor = runtimeTheme.focusColor;
    radius = runtimeTheme.extension<AppShape>()!.avatarTile;
    half = runtimeControlMetrics.half;
  }

  /// Стиль основного заголовка с учётом темы.
  late final TextStyle titleStyle;

  /// Стиль поясняющего текста в содержимом.
  late final TextStyle bodyStyle;

  /// Внутренние отступы между содержимым и краями поверхности.
  late final EdgeInsets padding;

  /// Верхний и нижний отступы раскрываемой области.
  late final EdgeInsets bodyPadding;

  /// Внутренние отступы кнопки заголовка.
  late final EdgeInsets buttonPadding;

  /// Минимальная область нажатия заголовка секции.
  late final Size minSize;

  /// Основной интервал между соседними элементами композиции.
  late final double gap;

  /// Толщина индикатора клавиатурного фокуса.
  late final double focusWidth;

  /// Расстояние между индикатором фокуса и поверхностью кнопки.
  late final double focusOffset;

  /// Коэффициент для деления размеров пополам при расчётах отступов.
  late final double half;

  /// Число четвертей оборота для указателя раскрытия.
  late final int turns;

  /// Выравнивание с заполнением доступной ширины или высоты поперечной оси.
  late final CrossAxisAlignment stretch;

  /// Прозрачный цвет, через который видна поверхность под элементом.
  late final Color transparent;

  /// Цвет индикатора клавиатурного фокуса.
  late final Color focusColor;

  /// Скругление углов поверхности.
  late final BorderRadius radius;
}
