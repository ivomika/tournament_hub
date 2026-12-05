import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/typography/app_type_roles.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_score_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_responsive.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_control_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/spacing/app_spacing.dart';

/// Форма представления счёта, от которой зависят типографика и цвет.
enum AppScoreKind {
  /// Два значения с общим разделителем.
  pair,

  /// Одно значение с акцентным цветом.
  fixed,
}

/// Тема счёта с раздельными стилями значений и разделителя.
class AppScoreTheme {
  /// Подбирает типографику и цвет по варианту счёта и ширине окна.
  AppScoreTheme.of(BuildContext context, AppScoreKind kind) {
    final runtimeTheme = Theme.of(context),
        runtimeScoreMetrics = runtimeTheme.extension<AppScoreMetrics>()!,
        runtimeResponsive = runtimeTheme.extension<AppResponsive>()!,
        roles = runtimeTheme.extension<AppTypeRoles>()!,
        runtimeControlMetrics = runtimeTheme.extension<AppControlMetrics>()!;
    final desktop =
        MediaQuery.sizeOf(context).width >
        runtimeResponsive.mobileToDesktopWidth;
    valueStyle = roles.score.copyWith(
      fontSize: kind == AppScoreKind.pair && desktop
          ? runtimeScoreMetrics.desktopSize
          : roles.score.fontSize,
      color: kind == AppScoreKind.fixed
          ? runtimeTheme.colorScheme.primary
          : runtimeTheme.colorScheme.onSurface,
    );
    separatorStyle = roles.interfaceStyle(
      runtimeTheme.textTheme.titleLarge!.copyWith(
        fontWeight: runtimeControlMetrics.regularWeight,
        height: runtimeScoreMetrics.lineHeight,
        letterSpacing: roles.normalTracking,
        color: runtimeTheme.disabledColor,
      ),
    );
    gap = runtimeTheme.extension<AppSpacing>()!.space24;
    center = runtimeControlMetrics.center;
  }

  /// Стиль числового или текстового значения с учётом его визуального приоритета.
  late final TextStyle valueStyle;

  /// Стиль символа между двумя значениями счёта.
  late final TextStyle separatorStyle;

  /// Горизонтальное расстояние между разделителем и каждым значением счёта.
  late final double gap;

  /// Центрирование содержимого по основной оси.
  late final MainAxisAlignment center;
}
