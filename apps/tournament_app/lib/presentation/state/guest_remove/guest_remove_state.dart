import 'package:flutter/foundation.dart';

/// Данные запроса подтверждения удаления гостя.
@immutable
sealed class GuestRemoveScreenState {
  /// Создаёт неизменяемый снимок данных удаления гостя.
  const factory GuestRemoveScreenState({required String description}) =
      _GuestRemoveScreenState;

  const GuestRemoveScreenState._({required this.description});

  /// Пояснение, которое сопровождает основной заголовок или действие.
  final String description;
}

final class _GuestRemoveScreenState extends GuestRemoveScreenState {
  const _GuestRemoveScreenState({required super.description}) : super._();
}
