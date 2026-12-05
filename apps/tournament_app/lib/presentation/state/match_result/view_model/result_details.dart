import 'package:flutter/foundation.dart';

/// Закрытый список дополнительных секций формы результата.
@immutable
sealed class ResultDetails {
  /// Создаёт вариант формы результата схватки с заданными значениями.
  const ResultDetails({
    required this.title,
    required this.expanded,
    required this.onToggle,
  });

  /// Заголовок, переданный вызывающей стороной для текущего представления.
  final String title;

  /// Указывает, видимо ли дополнительное содержимое секции.
  final bool expanded;

  /// Запрашивает изменение раскрытого состояния.
  final VoidCallback? onToggle;
}

/// Секция с действиями применения технического результата и снятия участника.
class ResultActionsDetails extends ResultDetails {
  /// Создаёт вариант формы результата схватки с заданными значениями.
  const ResultActionsDetails({
    required super.title,
    required super.expanded,
    required super.onToggle,
    required this.onTechnical,
    required this.onWithdraw,
  });

  /// Запрашивает оформление технического результата.
  final VoidCallback? onTechnical;

  /// Запрашивает исключение участника из оставшихся схваток.
  final VoidCallback? onWithdraw;
}

/// Информационная секция с пояснением результата.
class ResultExplanationDetails extends ResultDetails {
  /// Создаёт вариант формы результата схватки с заданными значениями.
  const ResultExplanationDetails({
    required super.title,
    required super.expanded,
    required super.onToggle,
    required this.text,
  });

  /// Текст для вывода в данном элементе.
  final String text;
}
