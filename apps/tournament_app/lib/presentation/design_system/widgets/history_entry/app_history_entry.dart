import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/widgets/history_entry/app_history_entry_theme.dart';
import 'package:tournament_app/presentation/design_system/widgets/identity/app_identity.dart';
import 'package:tournament_app/presentation/design_system/foundation/icons/app_icon.dart';
import 'package:tournament_app/presentation/design_system/foundation/icons/app_glyph.dart';

/// Отображает прошлый турнир с датой, именем победителя и его персонажем.
class AppHistoryEntry extends StatelessWidget {
  /// Принимает готовые подписи для текущей локали. При переданном обработчике карточка открывает историю турнира.
  const AppHistoryEntry({
    required this.name,
    required this.dateLabel,
    required this.winnerCharacter,
    required this.winnerName,
    required this.initials,
    required this.onOpen,
    this.prominent = false,
    super.key,
  });

  /// Название завершённого турнира.
  final String name;

  /// Дата турнира, заранее отформатированная для текущей локали.
  final String dateLabel;

  /// Имя персонажа, которым играл победитель.
  final String winnerCharacter;

  /// Имя победителя турнира.
  final String winnerName;

  /// Инициалы победителя для аватара.
  final String initials;

  /// Запрашивает просмотр итогов турнира. При null карточка не открывается.
  final VoidCallback? onOpen;

  /// Выбирает выделенный вариант карточки для заметной записи истории.
  final bool prominent;

  @override
  Widget build(BuildContext context) {
    final appearance = AppHistoryEntryTheme.of(context, prominent);
    return InkWell(
      onTap: onOpen,
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: appearance.minHeight),
        child: DecoratedBox(
          decoration: appearance.decoration,
          child: Padding(
            padding: appearance.padding,
            child: Column(
              mainAxisSize: appearance.min,
              crossAxisAlignment: appearance.stretch,
              children: [
                Text(dateLabel, style: appearance.caption),
                SizedBox(height: appearance.small),
                Text(name, style: appearance.title),
                SizedBox(height: appearance.small),
                Row(
                  children: [
                    AppIcon(
                      AppGlyph.trophy,
                      color: appearance.accentHero.color,
                    ),
                    SizedBox(width: appearance.small),
                    Expanded(
                      child: AppIdentity(
                        primary: winnerCharacter,
                        initials: initials,
                        secondary: winnerName,
                        theme: appearance.identity,
                      ),
                    ),
                    if (onOpen != null) ...[
                      SizedBox(width: appearance.small),
                      AppIcon(AppGlyph.chevron, color: appearance.body.color),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
