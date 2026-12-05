import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/l10n/generated/foundation_localizations.dart';
import 'package:tournament_app/presentation/state/base/view_model/player_display.dart';
import 'package:tournament_app/presentation/design_system/widgets/data_table/app_table_models.dart';
import 'package:tournament_app/presentation/screens/tournament/tournament_screen.dart';
import 'package:tournament_app/presentation/state/tournament/tournament_state.dart';

/// Поддерживаемые варианты экрана текущего турнира и их визуальное назначение.
enum TournamentSample {
  /// Сценарий Double Elimination с верхней и нижней сетками.
  de,

  /// Сценарий Single Elimination с одной сеткой.
  se,

  /// Сценарий Round Robin с круговым расписанием.
  rr,

  /// Сценарий равенства очков, требующий дополнительного решения.
  tiebreak,
}

/// Показывает воспроизводимое состояние экрана текущего турнира при заданных входных данных.
class TournamentFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец экрана текущего турнира для визуального сценария.
  const TournamentFixture({required this.sample, super.key});

  /// Детерминированный вариант оформления, выбранный для предпросмотра.
  final TournamentSample sample;

  /// Оставляет кнопку активной в примере без побочных эффектов при нажатии.
  static void action() {}

  List<TournamentDetail> _resolveDetails(
    FoundationLocalizations localizations,
    bool rr,
    bool tie,
  ) {
    if (rr) {
      return [
        TournamentDetail(
          title: localizations.screenStandings,
          expanded: false,
          onToggle: action,
          content: TournamentTableContent(
            caption: localizations.tableCaption,
            columns: [
              AppTableColumn(label: localizations.tableParticipant),
              AppTableColumn(
                label: localizations.tablePoints,
                alignment: AppTableAlignment.trailing,
              ),
              AppTableColumn(
                label: localizations.tableMatches,
                alignment: AppTableAlignment.trailing,
              ),
            ],
            rows: [
              AppTableRow(const [
                AppTableIdentityCell(
                  primary: 'Sub-Zero',
                  secondary: 'Иван',
                  initials: 'SZ',
                ),
                AppTableTextCell('2'),
                AppTableTextCell('1'),
              ]),
              AppTableRow(const [
                AppTableIdentityCell(
                  primary: 'Scorpion',
                  secondary: 'Алексей',
                  initials: 'SC',
                ),
                AppTableTextCell('0'),
                AppTableTextCell('1'),
              ]),
              AppTableRow(const [
                AppTableIdentityCell(
                  primary: 'Kitana',
                  secondary: 'Мария',
                  initials: 'KT',
                ),
                AppTableTextCell('0'),
                AppTableTextCell('0'),
              ]),
            ],
          ),
        ),
        TournamentDetail(
          title: localizations.screenMatchResults,
          expanded: false,
          onToggle: action,
          content: TournamentTextContent(
            localizations.screenStandingsResultsNote,
          ),
        ),
      ];
    }
    if (tie) {
      return [
        TournamentDetail(
          title: localizations.screenHowPlaces,
          expanded: false,
          onToggle: action,
          content: TournamentTextContent(localizations.screenTiebreakDetails),
        ),
      ];
    }
    return [
      TournamentDetail(
        title: localizations.screenManagement,
        expanded: false,
        onToggle: action,
        content: TournamentActionsContent([
          TournamentAction(
            label: localizations.screenWithdrawAction,
            onPressed: action,
          ),
          TournamentAction(
            label: localizations.screenResultCorrect,
            onPressed: action,
          ),
        ]),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final localizations = FoundationLocalizations.of(context);
    final rr = sample == TournamentSample.rr,
        tie = sample == TournamentSample.tiebreak;
    return TournamentScreen(
      state: TournamentScreenState(
        title: 'Пятничный турнир',
        roundLabel: switch (sample) {
          TournamentSample.de => 'Верхняя сетка · Раунд 1 · FT1',
          TournamentSample.se => 'Полуфинал · FT1',
          TournamentSample.rr => 'Сейчас · FT2',
          TournamentSample.tiebreak => 'Переигровка · За итоговое место · FT2',
        },
        left: const PlayerDisplay(
          character: 'Sub-Zero',
          name: 'Иван',
          initials: 'SZ',
        ),
        right: const PlayerDisplay(
          character: 'Scorpion',
          name: 'Алексей',
          initials: 'SC',
        ),
        leftScore: '0',
        rightScore: '0',
        leftPoints: rr ? '2 очка' : null,
        rightPoints: rr ? '0 очков' : null,
        hasBracket: !rr && !tie,
        nextPlayers: [
          const PlayerDisplay(
            character: 'Kitana',
            name: 'Мария',
            initials: 'KT',
          ),
          rr || tie
              ? const PlayerDisplay(
                  character: 'Sub-Zero',
                  name: 'Иван',
                  initials: 'SZ',
                )
              : const PlayerDisplay(
                  character: 'Raiden',
                  name: 'Олег',
                  initials: 'RD',
                ),
        ],
        details: _resolveDetails(localizations, rr, tie),
      ),
      onBack: action,
      onShare: action,
      onBracket: action,
      onResult: action,
    );
  }
}
