import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/components/score_choice/app_score_choice.dart';
import 'package:tournament_app/presentation/l10n/generated/foundation_localizations.dart';

/// Поддерживаемые варианты выбора стороны результата и их визуальное назначение.
enum ScoreChoiceValue {
  /// Сторона слева в отображаемой схватке или композиции.
  left,

  /// Сторона справа в отображаемой схватке или композиции.
  right,
}

/// Показывает воспроизводимое состояние выбора стороны результата при заданных входных данных.
class ScoreChoiceFixture extends StatefulWidget {
  /// Создаёт воспроизводимый образец выбора стороны результата для визуального сценария.
  const ScoreChoiceFixture({
    this.selected = ScoreChoiceValue.left,
    this.disabled = false,
    super.key,
  });

  /// Сторона, которая показана выбранной при построении примера.
  final ScoreChoiceValue selected;

  /// Блокирует действия элемента и включает неактивное оформление.
  final bool disabled;
  @override
  State<ScoreChoiceFixture> createState() => _ScoreChoiceFixtureState();
}

class _ScoreChoiceFixtureState extends State<ScoreChoiceFixture> {
  late ScoreChoiceValue _value = widget.selected;
  @override
  void didUpdateWidget(covariant ScoreChoiceFixture old) {
    super.didUpdateWidget(old);
    if (old.selected != widget.selected) _value = widget.selected;
  }

  void _choose(ScoreChoiceValue value) {
    _value = value;
    setState(_rebuild);
  }

  void _rebuild() {}
  @override
  Widget build(BuildContext context) {
    final localizations = FoundationLocalizations.of(context);
    return AppScoreChoice<ScoreChoiceValue>(
      label: localizations.scoreChoiceLabel,
      value: _value,
      onChanged: widget.disabled ? null : _choose,
      options: [
        AppScoreOption(
          value: ScoreChoiceValue.left,
          label: localizations.scoreChoiceLeft,
        ),
        AppScoreOption(
          value: ScoreChoiceValue.right,
          label: localizations.scoreChoiceRight,
        ),
      ],
    );
  }
}
