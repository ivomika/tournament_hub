import 'package:flutter/foundation.dart';
import 'package:tournament_app/presentation/state/setup/view_model/setup_ft_control.dart';

export 'package:tournament_app/presentation/state/setup/view_model/setup_ft_control.dart';

/// Поддерживаемые варианты настройки турнира и их визуальное назначение.
enum TournamentFormatDisplay {
  /// Формат с верхней и нижней сетками.
  doubleElimination,

  /// Формат с выбыванием после первого поражения.
  singleElimination,

  /// Формат, в котором каждый участник играет с каждым.
  roundRobin,
}

/// Данные формы настройки формата турнира и параметров схваток.
@immutable
sealed class SetupScreenState {
  /// Создаёт неизменяемый снимок данных настройки турнира.
  factory SetupScreenState({
    required TournamentFormatDisplay format,
    required String formatTitle,
    required String formatHint,
    required Iterable<SetupFtControl> controls,
    String? notice,
  }) = _SetupScreenState;

  SetupScreenState._({
    required this.format,
    required this.formatTitle,
    required this.formatHint,
    required Iterable<SetupFtControl> controls,
    this.notice,
  }) : controls = List.unmodifiable(controls);

  /// Текущий формат турнира для селектора.
  final TournamentFormatDisplay format;

  /// Полное локализованное название выбранного формата.
  final String formatTitle;

  /// Короткое объяснение выбранного формата рядом с селектором.
  final String formatHint;

  /// Готовое сообщение, которое экран показывает в отдельном блоке.
  final String? notice;

  /// Степперы количества побед, применимые к выбранному формату.
  final List<SetupFtControl> controls;
}

final class _SetupScreenState extends SetupScreenState {
  _SetupScreenState({
    required super.format,
    required super.formatTitle,
    required super.formatHint,
    required super.controls,
    super.notice,
  }) : super._();
}
