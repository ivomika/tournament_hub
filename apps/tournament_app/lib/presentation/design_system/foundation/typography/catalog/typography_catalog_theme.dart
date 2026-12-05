import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/colors/app_theme_colors.dart';
import 'package:tournament_app/presentation/design_system/foundation/layout/foundation_layout.dart';
import 'package:tournament_app/presentation/design_system/foundation/theme/theme_extensions.dart';

/// Геометрия и оформление образцов каталога типографики.
class TypographyCatalogTheme {
  /// Создаёт элемент с переданными настройками отображения.
  const TypographyCatalogTheme(this.theme);

  /// Читает соответствующее расширение основной темы из переданного BuildContext.
  factory TypographyCatalogTheme.of(BuildContext context) =>
      TypographyCatalogTheme(Theme.of(context));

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

  /// Оформление короткой метки элемента или поля.
  TextStyle get label =>
      theme.textTheme.labelLarge!.copyWith(color: theme.colorScheme.primary);

  /// Стиль пояснения, которое сопровождает образец.
  TextStyle get details => theme.textTheme.bodySmall!.copyWith(
    color: theme.colorScheme.onSurfaceVariant,
  );

  /// Стиль демонстрационного текста, не зависящий от метки образца.
  TextStyle sampleStyle(TextStyle base) =>
      base.copyWith(color: theme.colorScheme.onSurface);
}
