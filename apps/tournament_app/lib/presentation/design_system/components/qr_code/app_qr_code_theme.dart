import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/spacing/app_spacing.dart';
import 'package:tournament_app/presentation/design_system/foundation/shape/app_shape.dart';
import 'package:tournament_app/presentation/design_system/foundation/typography/app_type_roles.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_qr_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_responsive.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_field_metrics.dart';

/// Тема геометрии и контраста QR-кода и его текстовой подписи.
class AppQrCodeTheme {
  /// Разрешает метрики QR-кода и выбирает размер для текущей ширины окна.
  AppQrCodeTheme.of(BuildContext context) {
    final runtimeTheme = Theme.of(context),
        runtimeSpacing = runtimeTheme.extension<AppSpacing>()!,
        runtimeQrMetrics = runtimeTheme.extension<AppQrMetrics>()!,
        runtimeResponsive = runtimeTheme.extension<AppResponsive>()!,
        roles = runtimeTheme.extension<AppTypeRoles>()!;
    moduleRadius = runtimeQrMetrics.moduleRadius;
    finderOuterRadius = runtimeQrMetrics.finderOuterRadius;
    finderGapRadius = runtimeQrMetrics.finderGapRadius;
    finderCenterRadius = runtimeQrMetrics.finderCenterRadius;
    quietZone = runtimeQrMetrics.quietZone;
    extent =
        MediaQuery.sizeOf(context).width >
            runtimeResponsive.mobileToDesktopWidth
        ? runtimeQrMetrics.desktopExtent
        : runtimeQrMetrics.mobileExtent;
    squareRadius = Radius.circular(runtimeSpacing.space0);
    aspectRatio = runtimeQrMetrics.aspectRatio;
    codeFit = runtimeQrMetrics.codeFit;
    blendMode = runtimeQrMetrics.blendMode;
    background = runtimeTheme.colorScheme.onSurface;
    foreground = runtimeTheme.scaffoldBackgroundColor;
    radius = runtimeTheme.extension<AppShape>()!.panel;
    codeStyle = roles.score.copyWith(
      fontSize: runtimeTheme.textTheme.titleLarge!.fontSize,
      height: runtimeQrMetrics.codeLine,
      color: foreground,
    );
    codePadding = EdgeInsets.only(
      left: runtimeSpacing.space16,
      right: runtimeSpacing.space16,
      bottom: runtimeSpacing.space24,
    );
    stretch = runtimeTheme.extension<AppFieldMetrics>()!.stretch;
  }

  /// Радиус скругления углов тёмного модуля в долях стороны модуля.
  late final double moduleRadius;

  /// Радиус внешних углов позиционного маркера в единицах матрицы.
  late final double finderOuterRadius;

  /// Радиус углов светлого промежутка позиционного маркера в единицах матрицы.
  late final double finderGapRadius;

  /// Радиус углов внутреннего квадрата позиционного маркера в единицах матрицы.
  late final double finderCenterRadius;

  /// Ширина свободного поля вокруг матрицы в модулях QR.
  late final double quietZone;

  /// Предельная ширина карточки QR-кода для текущего размера окна.
  late final double extent;

  /// Отношение ширины к высоте области изображения QR.
  late final double aspectRatio;

  /// Способ подгонки текстовой подписи под ширину карточки.
  late final BoxFit codeFit;

  /// Режим смешивания из метрик QR. Текущий отрисовщик заполняет промежутки маркеров цветом фона.
  late final BlendMode blendMode;

  /// Светлый фон карточки и чистого поля по периметру матрицы.
  late final Color background;

  /// Цвет активных модулей матрицы и подписи под кодом.
  late final Color foreground;

  /// Скругления внешних углов элемента.
  late final BorderRadius radius;

  /// Нулевое скругление внутренних углов соединённых модулей.
  late final Radius squareRadius;

  /// Стиль необязательной текстовой подписи под матрицей.
  late final TextStyle codeStyle;

  /// Поля вокруг необязательной текстовой подписи под изображением.
  late final EdgeInsets codePadding;

  /// Растяжение дочернего элемента на всю доступную ширину по поперечной оси.
  late final CrossAxisAlignment stretch;
}
