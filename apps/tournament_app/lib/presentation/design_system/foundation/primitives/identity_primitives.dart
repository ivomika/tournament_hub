import 'package:flutter/material.dart';

/// Базовые значения геометрии идентификаторов участников, из которых собираются токены темы.
abstract final class IdentityPrimitives {
  /// Свободное пространство, учитываемое перед основным содержимым.
  static const leading = CrossAxisAlignment.start;

  /// Растягивает дочерние элементы на доступную ширину поперечной оси.
  static const stretch = CrossAxisAlignment.stretch;

  /// Выравнивает содержимое к началу поперечной оси.
  static const start = MainAxisAlignment.start;

  /// Правило размещения свободной высоты строки вокруг текста.
  static const textLeading = TextAlign.left;

  /// Множитель высоты строки для участника.
  static const participantLine = 1.4;

  /// Размер имени в карточке участника для компоновки и отображения.
  static const cardNameSize = 22.0;

  /// Размер шрифта для аватара в карточке участника.
  static const cardAvatarFont = 24.0;

  /// Радиус скругления для аватара в карточке участника.
  static const cardAvatarRadius = 22.0;

  /// Множитель высоты строки для вертикальной группы.
  static const stackedLine = 1.1;

  /// Коэффициент при расчёте геометрии для контейнера.
  static const containerFactor = 0.07;
}
