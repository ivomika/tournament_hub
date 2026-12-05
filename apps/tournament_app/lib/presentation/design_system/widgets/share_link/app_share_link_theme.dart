import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/spacing/app_spacing.dart';
import 'package:tournament_app/presentation/design_system/foundation/shape/app_shape.dart';
import 'package:tournament_app/presentation/design_system/foundation/typography/app_text_styles.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_responsive.dart';

/// Параметры оформления адреса подключения с отдельным действием копирования.
class AppShareLinkTheme {
  /// Получает цвета, внутренние поля и стиль текста из общей темы интерфейса.
  AppShareLinkTheme.of(BuildContext context) {
    final theme = Theme.of(context),
        spacing = theme.extension<AppSpacing>()!,
        responsive = theme.extension<AppResponsive>()!;
    background =
        MediaQuery.sizeOf(context).width > responsive.mobileToDesktopWidth
        ? theme.scaffoldBackgroundColor
        : theme.colorScheme.surface;
    radius = theme.extension<AppShape>()!.surface;
    padding = EdgeInsets.all(spacing.space16);
    gap = spacing.space8;
    style = AppTextStyles(theme).caption
        .copyWith(color: theme.colorScheme.onSurface);
  }

  /// Цвет фона основной поверхности.
  late final Color background;

  /// Скругление углов поверхности.
  late final BorderRadius radius;

  /// Внутренние отступы между содержимым и краями поверхности.
  late final EdgeInsets padding;

  /// Основной интервал между соседними элементами композиции.
  late final double gap;

  /// Стиль текста, согласованный с поверхностью и типографикой композиции.
  late final TextStyle style;
}
