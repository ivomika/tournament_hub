import 'dart:math' as math;

import 'package:tournament_app/presentation/design_system/foundation/borders/app_border_metrics.dart';
import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/spacing/app_spacing.dart';
import 'package:tournament_app/presentation/design_system/foundation/shape/app_shape.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_responsive.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_stepper_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_field_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_control_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/layout/foundation_layout.dart';
import 'package:tournament_app/presentation/design_system/foundation/typography/app_text_styles.dart';

/// Тема подписи, центрального значения и кнопок числового степпера.
class AppNumberStepperTheme {
  /// Подбирает метрики кнопок и поля из текущей темы приложения.
  AppNumberStepperTheme.of(BuildContext context) {
    final runtimeTheme = Theme.of(context),
        runtimeSpacing = runtimeTheme.extension<AppSpacing>()!,
        runtimeStepperMetrics = runtimeTheme.extension<AppStepperMetrics>()!,
        runtimeControlMetrics = runtimeTheme.extension<AppControlMetrics>()!;
    final runtimeBorderMetrics = runtimeTheme.extension<AppBorderMetrics>()!;
    focusWidth = runtimeBorderMetrics.highContrastFocus;
    focusOffset = runtimeBorderMetrics.focusOffset;
    focusColor = runtimeTheme.focusColor;
    half = runtimeControlMetrics.half;
    contentHeightFactor =
        runtimeControlMetrics.half + runtimeControlMetrics.half;
    height = runtimeTheme.extension<AppResponsive>()!.touchControlHeight;
    buttonSize = Size.square(height);
    outputWidth = runtimeSpacing.space48;
    inputWidth = runtimeSpacing.space32;
    labelStackWidth = runtimeStepperMetrics.labelStackWidth;
    disabledOpacity = runtimeStepperMetrics.disabledOpacity;
    enabledOpacity = runtimeControlMetrics.half + runtimeControlMetrics.half;
    background = runtimeTheme.colorScheme.surfaceContainerHigh;
    foreground = runtimeTheme.colorScheme.onSurface;
    disabled = runtimeTheme.disabledColor;
    hoverBackground = runtimeTheme.colorScheme.outlineVariant;
    transparent = runtimeControlMetrics.transparent;
    radius = runtimeTheme.extension<AppShape>()!.pill;
    buttonShape = RoundedRectangleBorder(borderRadius: radius);
    padding = EdgeInsets.all(runtimeSpacing.space0);
    smallGap = runtimeSpacing.space8;
    gap = runtimeSpacing.space16;
    fullWidth = runtimeTheme.extension<FoundationLayout>()!.fullWidth;
    labelStyle = AppTextStyles(runtimeTheme).caption
        .copyWith(color: runtimeTheme.colorScheme.onSurfaceVariant);
    valueStyle = AppTextStyles(runtimeTheme).label.copyWith(
      color: foreground,
      fontFeatures: runtimeStepperMetrics.numericFeatures,
    );
    textAlign = runtimeStepperMetrics.valueAlignment;
    center = runtimeStepperMetrics.center;
    start = runtimeTheme.extension<AppFieldMetrics>()!.start;
    spaceBetween = runtimeControlMetrics.spaceBetween;
    singleLine = runtimeTheme.extension<AppFieldMetrics>()!.singleLine;
  }

  /// Возвращает ширину, достаточную для текста значения с текущим масштабом шрифта и отступами.
  double outputExtent(BuildContext context, String value) {
    final painter = TextPainter(
      text: TextSpan(text: value, style: valueStyle),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
    )..layout();
    final width = math.max(outputWidth, painter.width.ceilToDouble());
    painter.dispose();
    return width;
  }

  /// Толщина индикатора клавиатурного фокуса в логических пикселях.
  late final double focusWidth;

  /// Расстояние от формы элемента до индикатора клавиатурного фокуса.
  late final double focusOffset;

  /// Коэффициент одной второй для вычисления половины размера или толщины.
  late final double half;

  /// Множитель естественной ширины и высоты при центрировании значения.
  late final double contentHeightFactor;

  /// Цвет индикатора клавиатурного фокуса.
  late final Color focusColor;

  /// Высота элемента в логических пикселях.
  late final double height;

  /// Базовая ширина центральных цифр в режиме отображения.
  late final double outputWidth;

  /// Ширина редактируемого поля значения.
  late final double inputWidth;

  /// Порог ширины, ниже которого подпись и степпер располагаются друг под другом.
  late final double labelStackWidth;

  /// Меньшая непрозрачность для недоступной кнопки.
  late final double disabledOpacity;

  /// Непрозрачность доступной кнопки в пределах от нуля до единицы.
  late final double enabledOpacity;

  /// Небольшой отступ между подписью и контролом.
  late final double smallGap;

  /// Расстояние между соседними частями элемента в логических пикселях.
  late final double gap;

  /// Ограничение, при котором элемент занимает всю доступную ширину.
  late final double fullWidth;

  /// Размер области обеих кнопок степпера в логических пикселях.
  late final Size buttonSize;

  /// Цвет подложки элемента.
  late final Color background;

  /// Цвет текста и других элементов переднего плана с учётом контраста подложки.
  late final Color foreground;

  /// Цвет содержимого недоступного элемента.
  late final Color disabled;

  /// Цвет подложки при наведении указателя.
  late final Color hoverBackground;

  /// Прозрачный цвет для состояний, в которых заливка должна отсутствовать.
  late final Color transparent;

  /// Скругления внешних углов элемента.
  late final BorderRadius radius;

  /// Форма кнопок изменения значения.
  late final OutlinedBorder buttonShape;

  /// Внутренние отступы между краем элемента и его содержимым.
  late final EdgeInsets padding;

  /// Стиль подписи, согласованный с типографикой и цветом компонента.
  late final TextStyle labelStyle;

  /// Стиль числового или текстового значения с учётом его визуального приоритета.
  late final TextStyle valueStyle;

  /// Выравнивание строк текста внутри области содержимого.
  late final TextAlign textAlign;

  /// Центрирует содержимое области значения по обеим осям.
  late final Alignment center;

  /// Выравнивание у начала поперечной оси.
  late final CrossAxisAlignment start;

  /// Распределение частей по краям с равномерным свободным пространством между ними.
  late final MainAxisAlignment spaceBetween;

  /// Ограничение содержимого одной строкой.
  late final int singleLine;
}
