import 'package:flutter/foundation.dart';

/// Данные главной для пустого состояния или продолжения турнира.
@immutable
sealed class HomeScreenState {
  /// Подготавливает главную без активного турнира.
  const factory HomeScreenState() = _HomeScreenState.empty;

  /// Готовит карточку турнира и копирует признаки этапов для неизменяемого показа.
  factory HomeScreenState.withTournament({
    required String name,
    required String formatLabel,
    required String participantCountLabel,
    required String stage,
    required List<bool> stageHighlights,
  }) {
    return _HomeScreenState(
      tournamentName: name,
      formatLabel: formatLabel,
      participantCountLabel: participantCountLabel,
      stage: stage,
      stageHighlights: List.unmodifiable(stageHighlights),
    );
  }

  const HomeScreenState._({
    required this.tournamentName,
    required this.formatLabel,
    required this.participantCountLabel,
    required this.stage,
    required this.stageHighlights,
  });

  /// Название активного турнира. При null главная выводит пустое состояние.
  final String? tournamentName;

  /// Короткое название формата. Используется только при наличии турнира.
  final String formatLabel;

  /// Число участников с подходящим склонением для показа на карточке.
  final String participantCountLabel;

  /// Локализованная подпись текущего этапа активного турнира.
  final String stage;

  /// Признаки выделения этапов в порядке их отображения на карточке.
  final List<bool> stageHighlights;
}

final class _HomeScreenState extends HomeScreenState {
  const _HomeScreenState({
    required super.tournamentName,
    required super.formatLabel,
    required super.participantCountLabel,
    required super.stage,
    required super.stageHighlights,
  }) : super._();

  const _HomeScreenState.empty()
    : super._(
        tournamentName: null,
        formatLabel: '',
        participantCountLabel: '',
        stage: '',
        stageHighlights: const [],
      );
}
