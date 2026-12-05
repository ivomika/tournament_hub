import 'package:flutter/foundation.dart';
import 'package:tournament_app/presentation/design_system/components/status_label/app_status_label.dart';

/// Поддерживаемые варианты формы результата схватки и их визуальное назначение.
enum MatchSide {
  /// Сторона слева в отображаемой схватке или композиции.
  left,

  /// Сторона справа в отображаемой схватке или композиции.
  right,
}

/// Закрытый список режимов представления результата схватки.
@immutable
sealed class ResultEntry {
  /// Создаёт вариант формы результата схватки с заданными значениями.
  const ResultEntry();
}

/// Режим прямого выбора победившей стороны.
class ChoiceResultEntry extends ResultEntry {
  /// Создаёт вариант формы результата схватки с заданными значениями.
  const ChoiceResultEntry(this.value);

  /// Значение, которое сравнивает или выводит компонент.
  final MatchSide value;
}

/// Режим редактирования счёта, в котором одна сторона зафиксирована.
class SteppedResultEntry extends ResultEntry {
  /// Создаёт вариант формы результата схватки с заданными значениями.
  const SteppedResultEntry({required this.fixedScore, required this.fixedSide});

  /// Подпись результата, который нельзя изменить в этом режиме.
  final String fixedScore;

  /// Сторона, значение которой оставлено фиксированным.
  final MatchSide fixedSide;
}

/// Представление технического результата с отдельной подписью каждой стороны.
class TechnicalResultEntry extends ResultEntry {
  /// Создаёт вариант формы результата схватки с заданными значениями.
  const TechnicalResultEntry({
    required this.leftOutcome,
    required this.rightOutcome,
    required this.leftTone,
    required this.rightTone,
    required this.note,
  });

  /// Локализованная подпись технического результата участника слева.
  final String leftOutcome;

  /// Локализованная подпись технического результата участника справа.
  final String rightOutcome;

  /// Дополнительная поясняющая строка рядом с основными данными.
  final String note;

  /// Семантическое оформление технического результата левой стороны.
  final AppStatusTone leftTone;

  /// Семантическое оформление технического результата правой стороны.
  final AppStatusTone rightTone;
}
