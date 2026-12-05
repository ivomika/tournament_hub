import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/components/score/app_score_theme.dart';
export 'package:tournament_app/presentation/design_system/components/score/app_score_theme.dart'
    show AppScoreKind;

/// Показывает счёт как пару значений или одно зафиксированное значение.
class AppScore extends StatelessWidget {
  /// Создаёт два значения счёта и разделитель с общей подписью для доступности.
  const AppScore.pair({
    required this.left,
    required this.right,
    required this.semanticLabel,
    required this.separator,
    super.key,
  }) : kind = AppScoreKind.pair;

  /// Создаёт одно акцентное значение счёта без разделителя.
  const AppScore.fixed({
    required this.left,
    required this.semanticLabel,
    super.key,
  }) : kind = AppScoreKind.fixed,
       right = null,
       separator = null;

  /// Вариант отображения пары или одного зафиксированного значения.
  final AppScoreKind kind;

  /// Левое значение пары или значение в одиночном режиме.
  final String left;

  /// Локализованное описание значения для программы чтения с экрана.
  final String semanticLabel;

  /// Правое значение пары. В одиночном режиме отсутствует.
  final String? right;

  /// Символ между значениями. Отсутствует в режиме одиночного значения.
  final String? separator;
  @override
  Widget build(BuildContext context) {
    final appearance = AppScoreTheme.of(context, kind);
    return Semantics(
      label: semanticLabel,
      excludeSemantics: true,
      child: Row(
        mainAxisAlignment: appearance.center,
        children: [
          Text(left, style: appearance.valueStyle),
          if (kind == AppScoreKind.pair) ...[
            SizedBox(width: appearance.gap),
            Text(separator!, style: appearance.separatorStyle),
            SizedBox(width: appearance.gap),
            Text(right!, style: appearance.valueStyle),
          ],
        ],
      ),
    );
  }
}
