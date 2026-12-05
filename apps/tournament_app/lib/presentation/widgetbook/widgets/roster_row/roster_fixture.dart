import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/widgets/roster_row/app_roster_row.dart';

/// Показывает воспроизводимое состояние строки состава турнира при заданных входных данных.
class RosterFixture extends StatefulWidget {
  /// Создаёт воспроизводимый образец строки состава турнира для визуального сценария.
  const RosterFixture({
    this.revealed = false,
    this.focused = false,
    this.disabled = false,
    this.long = false,
    super.key,
  });

  /// Показывает действие удаления без предварительного свайпа.
  final bool revealed;

  /// Показывает клавиатурный фокус на действии удаления.
  final bool focused;

  /// Блокирует действия элемента и включает неактивное оформление.
  final bool disabled;

  /// Подставляет длинное имя гостя для проверки доступного места в строке.
  final bool long;
  @override
  State<RosterFixture> createState() => _RosterFixtureState();
}

class _RosterFixtureState extends State<RosterFixture> {
  late final _states = WidgetStatesController();
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(_schedule);
  }

  void _schedule(Duration elapsed) {
    WidgetsBinding.instance.addPostFrameCallback(_apply);
    WidgetsBinding.instance.scheduleFrame();
  }

  void _apply(Duration elapsed) {
    if (mounted) _states.update(WidgetState.focused, widget.focused);
  }

  @override
  void didUpdateWidget(covariant RosterFixture old) {
    super.didUpdateWidget(old);
    if (old.focused != widget.focused) {
      _states.update(WidgetState.focused, widget.focused);
    }
  }

  @override
  void dispose() {
    _states.dispose();
    super.dispose();
  }

  void _remove() {} // Demo consumes intent; does not delete the participant.
  @override
  Widget build(BuildContext context) => AppRosterRow(
    key: ValueKey('${widget.revealed}-${widget.long}'),
    name: widget.long ? 'Александр Константинопольский' : 'Иван',
    initials: 'И',
    onRemove: widget.disabled ? null : _remove,
    initiallyRevealed: widget.revealed,
    removeStatesController: _states,
  );
}
