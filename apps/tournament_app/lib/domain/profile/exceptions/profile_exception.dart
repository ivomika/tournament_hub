import 'package:tournament_app/domain/profile/models/profile_failure_reason.dart';

/// Отказ операции профиля с типизированной причиной и необязательным исходным сбоем.
final class ProfileException implements Exception {
  /// Фиксирует причину, по которой операция не завершилась ожидаемым результатом.
  const ProfileException(this.reason, {this.cause});

  /// Категория отказа для обработки вызывающим сценарием или локализации.
  final ProfileFailureReason reason;

  /// Исходная техническая ошибка, если доступна. Может содержать чувствительные данные.
  final Object? cause;

  @override
  String toString() => 'ProfileException($reason, cause: ${cause.runtimeType})';
}
