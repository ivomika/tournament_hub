import 'package:flutter/material.dart';

/// Исходные стили для сборки основной TextTheme приложения.
abstract final class TypographyPrimitives {
  /// Множитель высоты строки для заголовка в плотной раскладке.
  static const compactHeaderLine = 1.4;

  /// Множитель высоты строки для заголовка в свободной раскладке.
  static const comfortableHeaderLine = 1.3;

  /// Межбуквенный интервал для обычного режима.
  static const normalTracking = 0.0;

  /// Имя гарнитуры основного интерфейса.
  static const interfaceFamily = 'Inter';

  /// Имя гарнитуры для заголовков и крупных акцентов.
  static const displayFamily = 'RobotoCondensed';

  /// Размер для иконки с максимальным визуальным приоритетом.
  static const display = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: displayFamily,
    fontSize: 60,
    letterSpacing: -2.4,
    fontWeight: FontWeight.w700,
    height: 1.05,
    fontVariations: [FontVariation('wght', 700)],
  );

  /// Оформление заголовка секции.
  static const heading = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: displayFamily,
    fontSize: 40,
    letterSpacing: -1,
    fontWeight: FontWeight.w700,
    height: 1.15,
    fontVariations: [FontVariation('wght', 700)],
  );

  /// Заголовок блока, используемый для его визуальной идентификации.
  static const title = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: interfaceFamily,
    fontSize: 26,
    letterSpacing: -0.91,
    fontWeight: FontWeight.w600,
    height: 1.25,
    fontVariations: [FontVariation('wght', 600)],
  );

  /// Оформление основного текста крупного размера.
  static const bodyLarge = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: interfaceFamily,
    fontSize: 20,
    letterSpacing: normalTracking,
    fontWeight: FontWeight.w400,
    height: 1.5,
    fontVariations: [FontVariation('wght', 400)],
  );

  /// Токен оформления основного текста интерфейса.
  static const body = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: interfaceFamily,
    fontSize: 18,
    letterSpacing: normalTracking,
    fontWeight: FontWeight.w400,
    height: 1.5,
    fontVariations: [FontVariation('wght', 400)],
  );

  /// Оформление короткой метки элемента или поля.
  static const label = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: interfaceFamily,
    fontSize: 16,
    letterSpacing: normalTracking,
    fontWeight: FontWeight.w600,
    height: 1.5,
    fontVariations: [FontVariation('wght', 600)],
  );

  /// Оформление короткого вспомогательного текста.
  static const caption = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: interfaceFamily,
    fontSize: 14,
    letterSpacing: normalTracking,
    fontWeight: FontWeight.w400,
    height: 1.5,
    fontVariations: [FontVariation('wght', 400)],
  );

  /// Оформление числового счёта матча.
  static const score = TextStyle(
    leadingDistribution: TextLeadingDistribution.even,
    fontFamily: displayFamily,
    fontSize: 60,
    letterSpacing: normalTracking,
    fontWeight: FontWeight.w700,
    height: 1,
    fontVariations: [FontVariation('wght', 700)],
    fontFeatures: [FontFeature.tabularFigures()],
  );
}
