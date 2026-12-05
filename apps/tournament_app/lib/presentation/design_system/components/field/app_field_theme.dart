import 'package:tournament_app/presentation/design_system/foundation/typography/app_type_roles.dart';
import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/spacing/app_spacing.dart';
import 'package:tournament_app/presentation/design_system/foundation/shape/app_shape.dart';
import 'package:tournament_app/presentation/design_system/foundation/borders/app_border_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_responsive.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_control_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_field_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/typography/app_text_styles.dart';

/// Формат поля, от которого зависят высота, выравнивание и число строк.
enum AppFieldKind {
  /// Поле с одной строкой ввода.
  singleLine,

  /// Поле с несколькими строками и выравниванием текста у верхнего края.
  multiline,
}

/// Оформление ввода, подписи и подсказки, разрешённое из общей темы.
class AppFieldTheme {
  /// Вычисляет оформление для формата поля, его доступности и наличия ошибки.
  AppFieldTheme.of(
    BuildContext context,
    AppFieldKind kind,
    bool enabled,
    bool invalid,
  ) {
    final theme = Theme.of(context),
        spacing = theme.extension<AppSpacing>()!,
        borders = theme.extension<AppBorderMetrics>()!,
        responsive = theme.extension<AppResponsive>()!,
        fieldMetrics = theme.extension<AppFieldMetrics>()!,
        controlMetrics = theme.extension<AppControlMetrics>()!,
        styles = AppTextStyles(theme);
    final multiline = kind == AppFieldKind.multiline;
    if (!multiline) {
      minHeight = responsive.touchControlHeight;
    } else if (MediaQuery.sizeOf(context).width >
        responsive.mobileToDesktopWidth) {
      minHeight = fieldMetrics.desktopMessageHeight;
    } else {
      minHeight = fieldMetrics.mobileMessageHeight;
    }
    radius = theme.extension<AppShape>()!.surface;
    background = enabled
        ? theme.colorScheme.surface
        : theme.colorScheme.surfaceContainerHigh;
    border = invalid && kind == AppFieldKind.singleLine
        ? theme.colorScheme.error
        : theme.colorScheme.outlineVariant;
    foreground = enabled ? theme.colorScheme.onSurface : theme.disabledColor;
    labelStyle = styles.caption.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    inputStyle = theme.extension<AppTypeRoles>()!.interfaceStyle(
      (multiline ? theme.textTheme.labelLarge! : theme.textTheme.bodyMedium!)
          .copyWith(
            color: foreground,
            fontWeight: multiline
                ? controlMetrics.regularWeight
                : theme.textTheme.bodyMedium!.fontWeight,
          ),
    );
    errorStyle = styles.caption.copyWith(color: theme.colorScheme.error);
    padding = multiline
        ? EdgeInsets.all(spacing.space16 + borders.hairline)
        : EdgeInsets.symmetric(horizontal: spacing.space24 + borders.hairline);
    borderWidth = borders.hairline;
    gap = spacing.space8;
    zero = spacing.space0;
    focusWidth = borders.highContrastFocus;
    focusOffset = borders.focusOffset;
    half = controlMetrics.half;
    focusColor = theme.focusColor;
    errorColor = theme.colorScheme.error;
    align = multiline ? controlMetrics.topLeft : fieldMetrics.centerLeft;
    crossAxis = fieldMetrics.stretch;
    supportingCrossAxis = fieldMetrics.start;
    singleLine = fieldMetrics.singleLine;
  }

  /// Нижняя граница высоты элемента в логических пикселях.
  late final double minHeight;

  /// Толщина обычной границы в логических пикселях.
  late final double borderWidth;

  /// Отступ между подписью, полем и подсказкой, а также между иконкой ошибки и текстом.
  late final double gap;

  /// Нулевое значение токена для размеров или отступов, которые можно убрать.
  late final double zero;

  /// Толщина индикатора клавиатурного фокуса в логических пикселях.
  late final double focusWidth;

  /// Расстояние от формы элемента до индикатора клавиатурного фокуса.
  late final double focusOffset;

  /// Коэффициент одной второй для вычисления половины размера или толщины.
  late final double half;

  /// Скругления внешних углов элемента.
  late final BorderRadius radius;

  /// Цвет подложки элемента.
  late final Color background;

  /// Цвет стандартной обводки элемента.
  late final Color border;

  /// Цвет текста и других элементов переднего плана с учётом контраста подложки.
  late final Color foreground;

  /// Цвет индикатора клавиатурного фокуса.
  late final Color focusColor;

  /// Цвет визуального обозначения ошибки.
  late final Color errorColor;

  /// Стиль подписи, согласованный с типографикой и цветом компонента.
  late final TextStyle labelStyle;

  /// Типографика и цвет введённого текста.
  late final TextStyle inputStyle;

  /// Стиль локализованного сообщения об ошибке под полем.
  late final TextStyle errorStyle;

  /// Внутренние отступы между краем элемента и его содержимым.
  late final EdgeInsets padding;

  /// Размещение области ввода внутри рамки поля.
  late final Alignment align;

  /// Выравнивание подписи и области ввода в общей колонке.
  late final CrossAxisAlignment crossAxis;

  /// Поперечное выравнивание иконки и текста в строке подсказки.
  late final CrossAxisAlignment supportingCrossAxis;

  /// Ограничение содержимого одной строкой.
  late final int singleLine;
}
