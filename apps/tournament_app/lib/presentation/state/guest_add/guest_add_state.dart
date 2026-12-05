import 'package:flutter/foundation.dart';

/// Текст, поясняющий добавление гостя к составу.
@immutable
sealed class GuestAddScreenState {
  /// Создаёт неизменяемый снимок данных добавления гостя.
  const factory GuestAddScreenState({required String notice}) =
      _GuestAddScreenState;

  const GuestAddScreenState._({required this.notice});

  /// Готовое сообщение, которое экран показывает в отдельном блоке.
  final String notice;
}

final class _GuestAddScreenState extends GuestAddScreenState {
  const _GuestAddScreenState({required super.notice}) : super._();
}
