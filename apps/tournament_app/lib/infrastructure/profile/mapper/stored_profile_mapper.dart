import 'package:tournament_app/domain/domain.dart';
import 'package:tournament_app/infrastructure/profile/dto/stored_profile_dto.dart';

/// Преобразует транспортную запись хранилища и доменный снимок профиля.
abstract final class StoredProfileMapper {
  /// Категоризует отсутствующее или пробельное имя как незавершённую регистрацию.
  static LocalProfile toDomain(StoredProfileDto record) {
    final name = record.name;
    return LocalProfile(
      id: ProfileId(UniqueIdentifier(record.identifier)),
      name: name == null || name.trim().isEmpty ? null : ProfileName(name),
    );
  }

  /// Сохраняет исходный ID и уже нормализованное имя доменного профиля.
  static StoredProfileDto fromDomain(LocalProfile profile) => StoredProfileDto(
    identifier: profile.id.value.value,
    name: profile.name?.value,
  );
}
