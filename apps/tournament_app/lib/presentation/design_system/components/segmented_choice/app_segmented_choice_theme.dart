import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/spacing/app_spacing.dart';
import 'package:tournament_app/presentation/design_system/foundation/shape/app_shape.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_control_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_field_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/borders/app_border_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/typography/app_type_roles.dart';

/// Оформление общей панели и отдельных сегментов, включая фокус и недоступность.
class AppSegmentedChoiceTheme {
  /// Подбирает оформление из текущей темы. Вложенная панель получает другой цвет подложки.
  AppSegmentedChoiceTheme.of(BuildContext context, {bool nested = false}) {
    final runtimeTheme = Theme.of(context),
        runtimeSpacing = runtimeTheme.extension<AppSpacing>()!,
        runtimeControlMetrics = runtimeTheme.extension<AppControlMetrics>()!,
        runtimeBorderMetrics = runtimeTheme.extension<AppBorderMetrics>()!;
    background = nested
        ? runtimeTheme.scaffoldBackgroundColor
        : runtimeTheme.colorScheme.surface;
    selectedBackground = runtimeTheme.colorScheme.surfaceContainerHigh;
    transparent = runtimeControlMetrics.transparent;
    foreground = runtimeTheme.colorScheme.onSurface;
    secondary = runtimeTheme.colorScheme.onSurfaceVariant;
    disabled = runtimeTheme.disabledColor;
    height = runtimeSpacing.space64;
    gap = runtimeSpacing.space8;
    padding = EdgeInsets.symmetric(horizontal: runtimeSpacing.space8);
    selectedInset = EdgeInsets.symmetric(vertical: runtimeSpacing.space8);
    radius = runtimeTheme.extension<AppShape>()!.pill;
    selectedStyle = runtimeTheme.extension<AppTypeRoles>()!.interfaceStyle(
      runtimeTheme.textTheme.labelLarge!,
    );
    normalStyle = runtimeTheme.extension<AppTypeRoles>()!.interfaceStyle(
      runtimeTheme.textTheme.labelLarge!.copyWith(
        fontWeight: runtimeControlMetrics.regularWeight,
      ),
    );
    stretch = runtimeTheme.extension<AppFieldMetrics>()!.stretch;
    focusWidth = runtimeBorderMetrics.highContrastFocus;
    focusOffset = runtimeBorderMetrics.focusOffset;
    focusColor = runtimeTheme.focusColor;
    half = runtimeControlMetrics.half;
    contentHeightFactor =
        runtimeControlMetrics.half + runtimeControlMetrics.half;
    zero = runtimeControlMetrics.zero;
  }

  /// Цвет подложки элемента.
  late final Color background;

  /// Цвет подложки активного сегмента.
  late final Color selectedBackground;

  /// Прозрачный цвет для состояний, в которых заливка должна отсутствовать.
  late final Color transparent;

  /// Цвет текста и других элементов переднего плана с учётом контраста подложки.
  late final Color foreground;

  /// Цвет текста доступного сегмента, который сейчас не выбран.
  late final Color secondary;

  /// Цвет содержимого недоступного элемента.
  late final Color disabled;

  /// Цвет индикатора клавиатурного фокуса.
  late final Color focusColor;

  /// Высота элемента в логических пикселях.
  late final double height;

  /// Горизонтальный промежуток между соседними сегментами.
  late final double gap;

  /// Толщина индикатора клавиатурного фокуса в логических пикселях.
  late final double focusWidth;

  /// Расстояние от формы элемента до индикатора клавиатурного фокуса.
  late final double focusOffset;

  /// Коэффициент одной второй для вычисления половины размера или толщины.
  late final double half;

  /// Нулевое значение токена для размеров или отступов, которые можно убрать.
  late final double zero;

  /// Множитель, сохраняющий естественную высоту выравниваемого содержимого.
  late final double contentHeightFactor;

  /// Внутренние отступы между краем элемента и его содержимым.
  late final EdgeInsets padding;

  /// Вертикальные отступы подложки активного сегмента внутри панели.
  late final EdgeInsets selectedInset;

  /// Скругления внешних углов элемента.
  late final BorderRadius radius;

  /// Оформление подписи выбранного сегмента.
  late final TextStyle selectedStyle;

  /// Оформление подписи остальных сегментов.
  late final TextStyle normalStyle;

  /// Растяжение дочернего элемента на всю доступную ширину по поперечной оси.
  late final CrossAxisAlignment stretch;
}
