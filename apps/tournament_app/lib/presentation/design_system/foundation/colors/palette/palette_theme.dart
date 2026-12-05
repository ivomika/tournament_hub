import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/colors/app_theme_colors.dart';
import 'package:tournament_app/presentation/design_system/foundation/layout/foundation_layout.dart';
import 'package:tournament_app/presentation/design_system/foundation/theme/theme_extensions.dart';

/// Параметры раскладки и цветовых образцов каталога палитры.
class PaletteTheme {
  /// Создаёт элемент с переданными настройками отображения.
  const PaletteTheme(this.theme);

  /// Читает соответствующее расширение основной темы из переданного BuildContext.
  factory PaletteTheme.of(BuildContext context) =>
      PaletteTheme(Theme.of(context));

  /// Расширение темы, которое используется при отрисовке компонента.
  final ThemeData theme;

  /// Роли палитры, используемые образцами и подписями.
  AppThemeColors get colors => AppThemeColors(theme);

  /// Ограничения раскладки и отступы содержимого.
  FoundationLayout get layout =>
      ThemeExtensions.require<FoundationLayout>(theme);

  /// Оформление заголовка секции.
  TextStyle get heading => theme.textTheme.headlineLarge!;

  /// Пояснение о назначении образца, показанное рядом с ним.
  TextStyle get description => theme.textTheme.bodyMedium!.copyWith(
    color: theme.colorScheme.onSurfaceVariant,
  );

  /// Короткое имя токена, показанное в каталоге.
  TextStyle get tokenLabel => theme.textTheme.labelLarge!;

  /// Значение токена, показываемое пользователю каталога.
  TextStyle get tokenValue => theme.textTheme.bodySmall!.copyWith(
    color: theme.colorScheme.onSurfaceVariant,
  );
}
