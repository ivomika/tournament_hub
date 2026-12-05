import 'package:flutter/foundation.dart';
import 'package:tournament_app/presentation/state/tournament/view_model/tournament_detail_content.dart';

/// Блок сведений о турнире с содержимым и признаком раскрытия.
@immutable
class TournamentDetail {
  /// Создаёт вариант экрана текущего турнира с заданными значениями.
  const TournamentDetail({
    required this.title,
    required this.expanded,
    required this.onToggle,
    required this.content,
  });

  /// Заголовок, переданный вызывающей стороной для текущего представления.
  final String title;

  /// Указывает, видимо ли дополнительное содержимое секции.
  final bool expanded;

  /// Запрашивает изменение раскрытого состояния.
  final VoidCallback? onToggle;

  /// Содержимое, показанное при раскрытии блока сведений.
  final TournamentDetailContent content;
}
