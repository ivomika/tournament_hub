import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/typography/app_type_roles.dart';
import 'package:tournament_app/presentation/design_system/foundation/typography/app_text_metrics.dart';

/// Готовые стили текста для семантических ролей основной темы.
class AppTextStyles {
  /// Создаёт элемент с переданными настройками отображения.
  const AppTextStyles(this.theme);

  /// Расширение темы, которое используется при отрисовке компонента.
  final ThemeData theme;
  AppTypeRoles get _roles => theme.extension<AppTypeRoles>()!;

  /// Размер для иконки с максимальным визуальным приоритетом.
  TextStyle get display => theme.textTheme.displayLarge!;

  /// Оформление заголовка секции.
  TextStyle get heading => theme.textTheme.headlineLarge!;

  /// Заголовок блока, используемый для его визуальной идентификации.
  TextStyle get title => _roles.interfaceStyle(theme.textTheme.titleLarge!);

  /// Оформление основного текста крупного размера.
  TextStyle get bodyLarge => _interface(theme.textTheme.bodyLarge!);

  /// Токен оформления основного текста интерфейса.
  TextStyle get body => _interface(theme.textTheme.bodyMedium!);

  /// Оформление короткой метки элемента или поля.
  TextStyle get label => _interface(theme.textTheme.labelLarge!);

  /// Оформление короткого вспомогательного текста.
  TextStyle get caption => _interface(theme.textTheme.bodySmall!);

  /// Оформление числового счёта матча.
  TextStyle get score => _roles.score;

  /// Оформление заголовка для плотной раскладки.
  TextStyle get compactHeader => _interface(
    theme.textTheme.labelLarge!.copyWith(
      height: theme.extension<AppTextMetrics>()!.compactHeaderLine,
    ),
  );

  /// Оформление заголовка для раскладки со свободным пространством.
  TextStyle get comfortableHeader => _interface(
    theme.textTheme.labelLarge!.copyWith(
      fontSize: theme.textTheme.bodyLarge!.fontSize,
      height: theme.extension<AppTextMetrics>()!.comfortableHeaderLine,
    ),
  );
  TextStyle _interface(TextStyle value) => _roles.interfaceStyle(value);
}
