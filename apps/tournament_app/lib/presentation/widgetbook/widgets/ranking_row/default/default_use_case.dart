import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/design_system/widgets/ranking_row/app_ranking_row.dart';
import 'package:tournament_app/presentation/design_system/layouts/screen_layout/app_screen_layout_theme.dart';
part 'package:tournament_app/presentation/widgetbook/widgets/ranking_row/default/ranking_row_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец в базовом состоянии.
final rankingRowDefaultUseCase = WidgetbookUseCase(
  name: 'places and points',
  builder: RankingRowDefaultUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние строки итоговой таблицы.
abstract final class RankingRowDefaultUseCase {
  /// Создаёт экземпляр строки итоговой таблицы для предпросмотра.
  static Widget build(BuildContext context) => const RankingRowFixture();
}
