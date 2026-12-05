import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/widgets/bracket_node/app_bracket_node.dart';
import 'package:tournament_app/presentation/design_system/widgets/bracket_map/app_bracket_point.dart';

/// Размещение одной карточки матча на полотне сетки.
@immutable
class AppBracketMapNode {
  /// Связывает координаты и содержимое матча с необязательным действием открытия.
  const AppBracketMapNode({
    required this.position,
    required this.label,
    required this.first,
    required this.second,
    required this.state,
    required this.onPressed,
  });

  /// Позиция элемента в локальных координатах полотна.
  final AppBracketPoint position;

  /// Видимая подпись элемента.
  final String label;

  /// Верхний слот матча с участником или подписью ожидания.
  final AppBracketSlot first;

  /// Нижний слот матча с участником или подписью ожидания.
  final AppBracketSlot second;

  /// Визуальная фаза матча, определяющая выделение карточки.
  final AppBracketState state;

  /// Запрашивает открытие связанного элемента. При null нажатие недоступно.
  final VoidCallback? onPressed;
}
