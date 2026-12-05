import 'package:flutter/foundation.dart';

/// Данные для отображения доступности связи с разработчиками.
@immutable
sealed class ContactScreenState {
  /// Создаёт неизменяемый снимок данных экрана связи с разработчиками.
  const factory ContactScreenState({required String notice}) =
      _ContactScreenState;

  const ContactScreenState._({required this.notice});

  /// Готовое сообщение, которое экран показывает в отдельном блоке.
  final String notice;
}

final class _ContactScreenState extends ContactScreenState {
  const _ContactScreenState({required super.notice}) : super._();
}
