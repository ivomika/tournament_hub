import 'package:flutter/foundation.dart';
import 'package:tournament_app/presentation/state/base/view_model/player_display.dart';
import 'package:tournament_app/presentation/state/match_result/view_model/result_details.dart';
import 'package:tournament_app/presentation/state/match_result/view_model/result_entry.dart';

export 'package:tournament_app/presentation/state/match_result/view_model/result_details.dart';
export 'package:tournament_app/presentation/state/match_result/view_model/result_entry.dart';

/// Контракт показа схватки и ввода или исправления её результата.
@immutable
sealed class MatchResultScreenState {
  /// Создаёт неизменяемый снимок данных формы результата схватки.
  const factory MatchResultScreenState({
    required String title,
    required String saveLabel,
    required String cancelLabel,
    required String tournamentTitle,
    required PlayerDisplay left,
    required PlayerDisplay right,
    required ResultEntry entry,
    required String inputLabel,
    String? errorText,
    ResultDetails? details,
  }) = _MatchResultScreenState;

  const MatchResultScreenState._({
    required this.title,
    required this.saveLabel,
    required this.cancelLabel,
    required this.tournamentTitle,
    required this.left,
    required this.right,
    required this.entry,
    required this.inputLabel,
    this.errorText,
    this.details,
  });

  /// Заголовок формы, например ввод или исправление результата.
  final String title;

  /// Подпись кнопки, подтверждающей введённый результат.
  final String saveLabel;

  /// Подпись действия, закрывающего форму без записи результата.
  final String cancelLabel;

  /// Имя турнира, к которому относится текущая схватка.
  final String tournamentTitle;

  /// Локализованная инструкция к вводу результата.
  final String inputLabel;

  /// Участник, отображаемый слева в форме результата.
  final PlayerDisplay left;

  /// Участник, отображаемый справа в форме результата.
  final PlayerDisplay right;

  /// Режим отображения и редактирования результата текущего матча.
  final ResultEntry entry;

  /// Пользовательское описание ошибки. При отсутствии ошибка не показывается.
  final String? errorText;

  /// Блок технических действий или пояснения. При null блок скрыт.
  final ResultDetails? details;
}

final class _MatchResultScreenState extends MatchResultScreenState {
  const _MatchResultScreenState({
    required super.title,
    required super.saveLabel,
    required super.cancelLabel,
    required super.tournamentTitle,
    required super.left,
    required super.right,
    required super.entry,
    required super.inputLabel,
    super.errorText,
    super.details,
  }) : super._();
}
