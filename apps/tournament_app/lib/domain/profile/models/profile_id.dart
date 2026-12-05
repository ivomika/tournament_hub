import 'package:tournament_app/domain/base/models/unique_identifier.dart';

/// Идентификатор профиля, отделённый по типу от ID других сущностей.
final class ProfileId {
  /// Связывает значение идентификатора с профилем.
  const ProfileId(this.value);

  /// Значение, используемое для сравнения профилей по идентичности.
  final UniqueIdentifier value;

  @override
  bool operator ==(Object other) => other is ProfileId && other.value == value;

  @override
  int get hashCode => value.hashCode;
}
