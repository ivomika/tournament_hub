import 'package:tournament_app/domain/profile/models/profile_id.dart';
import 'package:tournament_app/domain/profile/models/profile_name.dart';

/// Сохранённый локальный профиль с постоянным ID и необязательным именем.
final class LocalProfile {
  /// Создаёт снимок профиля. Отсутствующее имя означает незавершённую регистрацию.
  const LocalProfile({required this.id, this.name});

  /// Постоянный идентификатор, который сохраняется при регистрации и редактировании имени.
  final ProfileId id;

  /// Нормализованное имя профиля либо null, если имя ещё не задано.
  final ProfileName? name;

  /// Истина, когда профиль уже имеет имя и регистрацию можно пропустить.
  bool get isComplete => name != null;
}
