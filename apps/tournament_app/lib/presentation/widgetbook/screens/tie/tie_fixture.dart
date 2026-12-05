import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/l10n/generated/foundation_localizations.dart';
import 'package:tournament_app/presentation/design_system/widgets/data_table/app_table_models.dart';
import 'package:tournament_app/presentation/screens/tie/tie_screen.dart';
import 'package:tournament_app/presentation/state/tie/tie_state.dart';

/// Показывает воспроизводимое состояние экрана участников с равными очками при заданных входных данных.
class TieFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец экрана участников с равными очками для визуального сценария.
  const TieFixture({super.key});

  /// Оставляет кнопку активной в примере без побочных эффектов при нажатии.
  static void action() {}
  @override
  Widget build(BuildContext context) {
    final localizations = FoundationLocalizations.of(context);
    return TieScreen(
      state: TieScreenState(
        note: localizations.screenReplayNote,
        rulesExpanded: false,
        columns: [
          AppTableColumn(label: localizations.tableParticipant),
          AppTableColumn(
            label: localizations.tablePoints,
            alignment: AppTableAlignment.trailing,
          ),
          AppTableColumn(
            label: localizations.tableMatches,
            alignment: AppTableAlignment.trailing,
            semanticLabel: localizations.tableMatchesFull,
          ),
        ],
        rows: [
          AppTableRow(const [
            AppTableIdentityCell(
              primary: 'Sub-Zero',
              secondary: 'Иван',
              initials: 'SZ',
            ),
            AppTableTextCell('3'),
            AppTableTextCell('2'),
          ]),
          AppTableRow(const [
            AppTableIdentityCell(
              primary: 'Scorpion',
              secondary: 'Алексей',
              initials: 'SC',
            ),
            AppTableTextCell('3'),
            AppTableTextCell('2'),
          ]),
          AppTableRow(const [
            AppTableIdentityCell(
              primary: 'Kitana',
              secondary: 'Мария',
              initials: 'KT',
            ),
            AppTableTextCell('3'),
            AppTableTextCell('2'),
          ]),
        ],
      ),
      onBack: action,
      onShare: action,
      onToggleRules: action,
      onStart: action,
    );
  }
}
