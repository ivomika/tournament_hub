import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/shape/app_shape.dart';
import 'package:tournament_app/presentation/design_system/foundation/spacing/app_spacing.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_responsive.dart';

/// Определяет уровень подложки поверхности.
enum AppSurfaceTone {
  /// Базовая подложка на узком экране и приподнятая на широком.
  adaptive,

  /// Базовая подложка при любой ширине окна.
  surface,

  /// Приподнятая подложка при любой ширине окна.
  raised,
}

/// Геометрия углов для разных способов размещения поверхности.
enum AppSurfaceShape {
  /// Адаптивное скругление панели по размеру окна.
  panel,

  /// Скругление для поверхности внутри другого блока.
  nested,

  /// Обычное скругление самостоятельной карточки.
  card,

  /// Прямые углы у плоской поверхности.
  flat,

  /// Скругление, предусмотренное для панели.
  sheet,

  /// Скругляет только верхние углы большой панели.
  largeSheet,
}

/// Управляет пространством между краями поверхности и содержимым.
enum AppSurfaceInset {
  /// Добавляет стандартные одинаковые отступы по четырём сторонам.
  standard,

  /// Подводит содержимое вплотную к поверхности.
  none,
}

/// Оформление одной поверхности с фоном, скруглением и внутренними отступами.
class AppSurfaceTheme {
  /// Фиксирует готовое оформление для локальной поверхности.
  const AppSurfaceTheme({
    required this.color,
    required this.radius,
    required this.padding,
  });

  /// Разрешает оформление из общей темы с учётом ширины окна и вариантов поверхности.
  factory AppSurfaceTheme.of(
    BuildContext context,
    AppSurfaceTone tone,
    AppSurfaceShape shape,
    AppSurfaceInset inset,
  ) {
    final runtimeTheme = Theme.of(context),
        runtimeShape = runtimeTheme.extension<AppShape>()!,
        space = runtimeTheme.extension<AppSpacing>()!;
    final desktop =
        MediaQuery.sizeOf(context).width >
        runtimeTheme.extension<AppResponsive>()!.mobileToDesktopWidth;
    return AppSurfaceTheme(
      color:
          tone == AppSurfaceTone.raised ||
              (tone == AppSurfaceTone.adaptive && desktop)
          ? runtimeTheme.colorScheme.surfaceContainerHigh
          : runtimeTheme.colorScheme.surface,
      radius: switch (shape) {
        AppSurfaceShape.panel =>
          desktop ? runtimeShape.desktopSurface : runtimeShape.surface,
        AppSurfaceShape.nested => runtimeShape.nested,
        AppSurfaceShape.card => runtimeShape.surface,
        AppSurfaceShape.sheet => runtimeShape.sheet,
        AppSurfaceShape.largeSheet => BorderRadius.only(
          topLeft: runtimeShape.panel.topLeft,
          topRight: runtimeShape.panel.topRight,
        ),
        AppSurfaceShape.flat => BorderRadius.circular(space.space0),
      },
      padding: EdgeInsets.all(
        inset == AppSurfaceInset.none ? space.space0 : space.space24,
      ),
    );
  }

  /// Цвет подложки поверхности, включая адаптивную высоту визуального слоя.
  final Color color;

  /// Скругления внешних углов элемента.
  final BorderRadius radius;

  /// Внутренние отступы между краем элемента и его содержимым.
  final EdgeInsets padding;
}
