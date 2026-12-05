import 'package:tournament_app/domain/profile/exceptions/profile_exception.dart';
import 'package:tournament_app/domain/profile/models/profile_failure_reason.dart';

/// Непустое имя локального профиля без пробелов по краям.
final class ProfileName {
  /// Нормализует пользовательский ввод, сохраняя внутренние пробелы.
  /// Бросает [ProfileException], если после нормализации имя пусто.
  ProfileName(String input) : value = input.trim() {
    if (value.isEmpty) {
      throw const ProfileException(ProfileFailureReason.invalidName);
    }
  }

  /// Текст для хранения и отображения, который гарантированно непуст после trim.
  final String value;

  @override
  bool operator ==(Object other) =>
      other is ProfileName && other.value == value;

  @override
  int get hashCode => value.hashCode;
}
