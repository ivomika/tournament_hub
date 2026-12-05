import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/spacing/app_spacing.dart';
import 'package:tournament_app/presentation/design_system/foundation/shape/app_shape.dart';
import 'package:tournament_app/presentation/design_system/foundation/borders/app_border_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_responsive.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_select_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_control_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_field_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/typography/app_text_styles.dart';
import 'package:tournament_app/presentation/design_system/foundation/typography/app_type_roles.dart';

/// Тема поля выбора, раскрываемых вариантов и мобильной панели.
class AppSelectTheme {
  /// Подбирает оформление поля по теме, ширине окна и доступности взаимодействия.
  AppSelectTheme.of(BuildContext context, bool enabled) {
    final runtimeTheme = Theme.of(context),
        runtimeSpacing = runtimeTheme.extension<AppSpacing>()!,
        runtimeSelectMetrics = runtimeTheme.extension<AppSelectMetrics>()!,
        runtimeResponsive = runtimeTheme.extension<AppResponsive>()!,
        runtimeBorderMetrics = runtimeTheme.extension<AppBorderMetrics>()!,
        shape = runtimeTheme.extension<AppShape>()!,
        runtimeControlMetrics = runtimeTheme.extension<AppControlMetrics>()!,
        runtimeFieldMetrics = runtimeTheme.extension<AppFieldMetrics>()!,
        styles = AppTextStyles(runtimeTheme),
        roles = runtimeTheme.extension<AppTypeRoles>()!;
    desktop =
        MediaQuery.sizeOf(context).width >
        runtimeResponsive.mobileToDesktopWidth;
    zero = runtimeSpacing.space0;
    half = runtimeControlMetrics.half;
    color = enabled
        ? runtimeTheme.colorScheme.onSurface
        : runtimeTheme.disabledColor;
    background = runtimeTheme.colorScheme.surfaceContainerHigh;
    surface = runtimeTheme.colorScheme.surface;
    border = runtimeTheme.colorScheme.outlineVariant;
    accent = runtimeTheme.colorScheme.primary;
    transparent = runtimeControlMetrics.transparent;
    focusColor = runtimeTheme.focusColor;
    labelStyle = styles.caption.copyWith(
      color: runtimeTheme.colorScheme.onSurfaceVariant,
    );
    mobileLabel = roles.interfaceStyle(
      runtimeTheme.textTheme.labelLarge!.copyWith(
        fontWeight: runtimeControlMetrics.regularWeight,
        color: color,
      ),
    );
    selectedStyle = roles.interfaceStyle(
      mobileLabel.copyWith(fontWeight: runtimeSelectMetrics.selectedWeight),
    );
    desktopStyle = roles.interfaceStyle(
      runtimeTheme.textTheme.bodyMedium!.copyWith(
        fontWeight: runtimeSelectMetrics.optionWeight,
        height: runtimeSelectMetrics.desktopLine,
        color: color,
      ),
    );
    titleStyle = roles.interfaceStyle(
      runtimeTheme.textTheme.titleLarge!.copyWith(
        fontSize: runtimeSelectMetrics.sheetTitleSize,
        height: runtimeSelectMetrics.sheetTitleLine,
        letterSpacing: roles.normalTracking,
      ),
    );
    optionStyle = roles.interfaceStyle(
      runtimeTheme.textTheme.labelLarge!.copyWith(
        fontWeight: runtimeSelectMetrics.optionWeight,
        color: color,
      ),
    );
    descriptionStyle = styles.caption.copyWith(
      color: runtimeTheme.colorScheme.onSurfaceVariant,
    );
    gap = runtimeSpacing.space8;
    sectionGap = runtimeSpacing.space24;
    headerGap = runtimeSpacing.space16;
    handleGap = runtimeSpacing.space20;
    descriptionTop = runtimeSpacing.space12;
    height = desktop
        ? runtimeResponsive.touchControlHeight
        : runtimeResponsive.compactControlHeight;
    padding = desktop
        ? EdgeInsets.only(
            left: runtimeSpacing.space20 + runtimeBorderMetrics.hairline,
            right: runtimeSpacing.space16,
          )
        : EdgeInsets.all(zero);
    radius = desktop
        ? shape.nested
        : BorderRadius.circular(runtimeSpacing.space0);
    borderWidth = desktop ? runtimeBorderMetrics.hairline : zero;
    focusWidth = runtimeBorderMetrics.highContrastFocus;
    focusOffset = runtimeBorderMetrics.focusOffset;
    sheetRadius = shape.sheet;
    sheetPadding = EdgeInsets.fromLTRB(
      runtimeSpacing.space24 + runtimeBorderMetrics.hairline,
      runtimeSpacing.space12 + runtimeBorderMetrics.hairline,
      runtimeSpacing.space24 + runtimeBorderMetrics.hairline,
      runtimeSelectMetrics.sheetBottom + MediaQuery.paddingOf(context).bottom,
    );
    sheetBorder = runtimeBorderMetrics.hairline;
    sheetMaxWidth = runtimeSelectMetrics.sheetMaxWidth;
    closeExtent = runtimeSelectMetrics.closeExtent;
    handleWidth = runtimeSelectMetrics.handleWidth;
    handleHeight = runtimeSelectMetrics.handleHeight;
    handleRadius = shape.pill;
    optionPadding = EdgeInsets.all(
      runtimeSpacing.space16 + runtimeBorderMetrics.hairline,
    );
    optionRadius = shape.nested;
    optionMinHeight = runtimeResponsive.touchControlHeight;
    chevronTurns = runtimeSelectMetrics.chevronTurns;
    stretch = runtimeFieldMetrics.stretch;
    start = runtimeFieldMetrics.start;
    center = runtimeControlMetrics.centerCross;
    spaceBetween = runtimeControlMetrics.spaceBetween;
  }

  /// Истина при ширине окна выше порога для настольной раскладки.
  late final bool desktop;

  /// Поворот значка раскрытия, заданный числом четвертей оборота.
  late final int chevronTurns;

  /// Нулевое значение токена для размеров или отступов, которые можно убрать.
  late final double zero;

  /// Коэффициент одной второй для вычисления половины размера или толщины.
  late final double half;

  /// Расстояние между соседними частями элемента в логических пикселях.
  late final double gap;

  /// Отступ после заголовочной части панели перед списком вариантов.
  late final double sectionGap;

  /// Интервал между заголовком панели и действием закрытия.
  late final double headerGap;

  /// Вертикальный отступ между ручкой панели и её содержимым.
  late final double handleGap;

  /// Верхний отступ пояснения относительно заголовка.
  late final double descriptionTop;

  /// Высота элемента в логических пикселях.
  late final double height;

  /// Толщина обычной границы в логических пикселях.
  late final double borderWidth;

  /// Толщина индикатора клавиатурного фокуса в логических пикселях.
  late final double focusWidth;

  /// Расстояние от формы элемента до индикатора клавиатурного фокуса.
  late final double focusOffset;

  /// Толщина верхней и боковых границ панели, также применяемая к границе строки выбора.
  late final double sheetBorder;

  /// Максимальная ширина панели на широком экране.
  late final double sheetMaxWidth;

  /// Размер квадратной области действия закрытия.
  late final double closeExtent;

  /// Ширина ручки панели в логических пикселях.
  late final double handleWidth;

  /// Высота ручки панели в логических пикселях.
  late final double handleHeight;

  /// Минимальная высота строки списка для нажатия.
  late final double optionMinHeight;

  /// Цвет надписи и значка с учётом доступности селектора.
  late final Color color;

  /// Цвет подложки элемента.
  late final Color background;

  /// Подложка мобильной панели выбора.
  late final Color surface;

  /// Цвет стандартной обводки элемента.
  late final Color border;

  /// Акцентный цвет признака текущего выбора.
  late final Color accent;

  /// Прозрачный цвет для состояний, в которых заливка должна отсутствовать.
  late final Color transparent;

  /// Цвет индикатора клавиатурного фокуса.
  late final Color focusColor;

  /// Стиль подписи, согласованный с типографикой и цветом компонента.
  late final TextStyle labelStyle;

  /// Стиль подписи внутри поля на мобильной раскладке.
  late final TextStyle mobileLabel;

  /// Усиленный стиль текущего значения в мобильном поле.
  late final TextStyle selectedStyle;

  /// Стиль текущего значения в настольной раскладке.
  late final TextStyle desktopStyle;

  /// Типографика заголовка мобильной панели выбора.
  late final TextStyle titleStyle;

  /// Стиль подписи строки варианта.
  late final TextStyle optionStyle;

  /// Типографика пояснения под заголовком панели.
  late final TextStyle descriptionStyle;

  /// Внутренние отступы между краем элемента и его содержимым.
  late final EdgeInsets padding;

  /// Внутренние отступы содержимого раскрытой панели.
  late final EdgeInsets sheetPadding;

  /// Поля вокруг подписи и признака выбора внутри строки.
  late final EdgeInsets optionPadding;

  /// Скругления внешних углов элемента.
  late final BorderRadius radius;

  /// Скругления внешних углов мобильной панели.
  late final BorderRadius sheetRadius;

  /// Скругление концов ручки панели.
  late final BorderRadius handleRadius;

  /// Скругления строки варианта.
  late final BorderRadius optionRadius;

  /// Растяжение дочернего элемента на всю доступную ширину по поперечной оси.
  late final CrossAxisAlignment stretch;

  /// Выравнивание у начала поперечной оси.
  late final CrossAxisAlignment start;

  /// Центрирование содержимого по основной оси.
  late final CrossAxisAlignment center;

  /// Распределение частей по краям с равномерным свободным пространством между ними.
  late final MainAxisAlignment spaceBetween;
}
