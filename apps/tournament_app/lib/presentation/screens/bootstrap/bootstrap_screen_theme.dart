import 'package:tournament_app/presentation/design_system/foundation/spacing/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/layouts/screen_layout/app_screen_layout_theme.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_screen_metrics.dart';

/// Токены экрана инициализации приложения, разрешаемые один раз для заданного контекста.
class BootstrapScreenTheme extends AppScreenLayoutTheme {
  /// Фиксирует набор токенов экрана инициализации приложения для заданной конфигурации.
  BootstrapScreenTheme.of(BuildContext context) : super.of(context) {
    final runtimeScreenMetrics = Theme.of(context)
        .extension<AppScreenMetrics>()!;
    centerLeft = Alignment(topLeft.x, centerAlign.y);
    top = runtimeScreenMetrics.bootTop - inset.top;
    final runtimeSpacing = Theme.of(context).extension<AppSpacing>()!;
    error = Theme.of(context).colorScheme.error;
    errorSize = runtimeSpacing.space32;
    markWidth = runtimeSpacing.space48;
    markHeight = runtimeSpacing.space4;
    blockHeight = runtimeScreenMetrics.bootBrandHeight;
    cueHeight = runtimeScreenMetrics.bootCueHeight;
    blockGap = runtimeScreenMetrics.bootGap;
    logo = hero.copyWith(fontSize: runtimeScreenMetrics.bootFont);
    accentLogo = logo.copyWith(color: accentHero.color);
  }

  /// Якорь логотипа у левого края области заставки.
  late final Alignment centerLeft;

  /// Пользовательское описание ошибки. При отсутствии ошибка не показывается.
  late final Color error;

  /// Размер знака ошибки на экране запуска.
  late final double errorSize;

  /// Ширина графической части логотипа приложения.
  late final double markWidth;

  /// Высота графической части логотипа приложения.
  late final double markHeight;

  /// Отступ сверху до области запуска.
  late final double top;

  /// Высота области, отведённой подсказке запуска.
  late final double cueHeight;

  /// Высота области индикатора или ошибки запуска.
  late final double blockHeight;

  /// Промежуток между составными элементами заставки.
  late final double blockGap;

  /// Стиль основной части названия Tournament HUB.
  late final TextStyle logo;

  /// Стиль акцентной части названия Tournament HUB.
  late final TextStyle accentLogo;
}
