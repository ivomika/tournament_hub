import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/spacing/app_spacing.dart';
import 'package:tournament_app/presentation/design_system/foundation/shape/app_shape.dart';
import 'package:tournament_app/presentation/design_system/foundation/typography/app_type_roles.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_responsive.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_control_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/borders/app_border_metrics.dart';

/// Оформление отдельных вариантов счёта в обычном, выбранном и недоступном состояниях.
class AppScoreChoiceTheme {
  /// Вычисляет токены вариантов счёта и клавиатурного фокуса из текущей темы.
  AppScoreChoiceTheme.of(BuildContext context) {
    final runtimeTheme = Theme.of(context),
        runtimeSpacing = runtimeTheme.extension<AppSpacing>()!,
        runtimeBorderMetrics = runtimeTheme.extension<AppBorderMetrics>()!,
        runtimeControlMetrics = runtimeTheme.extension<AppControlMetrics>()!;
    background = runtimeTheme.colorScheme.surfaceContainerHigh;
    selected = runtimeTheme.colorScheme.primary;
    foreground = runtimeTheme.colorScheme.onSurface;
    disabled = runtimeTheme.disabledColor;
    transparent = runtimeControlMetrics.transparent;
    border = runtimeTheme.colorScheme.outlineVariant;
    radius = runtimeTheme.extension<AppShape>()!.nested;
    height = runtimeTheme.extension<AppResponsive>()!.touchControlHeight;
    gap = runtimeSpacing.space16;
    borderWidth = runtimeBorderMetrics.hairline;
    focusWidth = runtimeBorderMetrics.highContrastFocus;
    focusOffset = runtimeBorderMetrics.focusOffset;
    focusColor = runtimeTheme.focusColor;
    half = runtimeControlMetrics.half;
    zero = runtimeControlMetrics.zero;
    style = runtimeTheme.extension<AppTypeRoles>()!.score.copyWith(
      fontSize: runtimeTheme.textTheme.headlineLarge!.fontSize,
    );
    padding = EdgeInsets.all(runtimeSpacing.space8);
    shape = RoundedRectangleBorder(borderRadius: radius);
    minimumSize = Size(runtimeControlMetrics.zero, height);
  }

  /// Цвет стандартной обводки элемента.
  late final Color border;

  /// Цвет подложки элемента.
  late final Color background;

  /// Заливка выбранного варианта счёта.
  late final Color selected;

  /// Цвет текста и других элементов переднего плана с учётом контраста подложки.
  late final Color foreground;

  /// Цвет содержимого недоступного элемента.
  late final Color disabled;

  /// Прозрачный цвет для состояний, в которых заливка должна отсутствовать.
  late final Color transparent;

  /// Цвет индикатора клавиатурного фокуса.
  late final Color focusColor;

  /// Скругления внешних углов элемента.
  late final BorderRadius radius;

  /// Типографика подписи варианта счёта.
  late final TextStyle style;

  /// Высота элемента в логических пикселях.
  late final double height;

  /// Расстояние между соседними вариантами счёта.
  late final double gap;

  /// Толщина обычной границы в логических пикселях.
  late final double borderWidth;

  /// Толщина индикатора клавиатурного фокуса в логических пикселях.
  late final double focusWidth;

  /// Расстояние от формы элемента до индикатора клавиатурного фокуса.
  late final double focusOffset;

  /// Коэффициент одной второй для вычисления половины размера или толщины.
  late final double half;

  /// Нулевое значение токена для размеров или отступов, которые можно убрать.
  late final double zero;

  /// Внутренние отступы между краем элемента и его содержимым.
  late final EdgeInsets padding;

  /// Форма интерактивной поверхности варианта.
  late final OutlinedBorder shape;

  /// Минимальная область нажатия варианта счёта.
  late final Size minimumSize;
}
