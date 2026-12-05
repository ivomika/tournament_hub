import 'package:tournament_app/domain/domain.dart';
import 'package:tournament_app/infrastructure/base/storage/contract/key_value_storage.dart';
import 'package:tournament_app/infrastructure/base/storage/exceptions/storage_access_exception.dart';
import 'package:tournament_app/infrastructure/profile/dto/stored_profile_dto.dart';
import 'package:tournament_app/infrastructure/profile/mapper/stored_profile_mapper.dart';

/// Хранит доменный снимок профиля в единственной записи локального хранилища.
final class StoredProfileAdapter implements ProfileRepositoryPort {
  /// Получает техническое хранилище, которое предоставляет чтение и подтверждение записи.
  const StoredProfileAdapter({required this.storage});

  /// Техническое хранилище строковой записи профиля.
  final KeyValueStorage storage;

  @override
  OperationRequest<LocalProfile?> read() => OperationSequence().start(_read);

  Future<LocalProfile?> _read(OperationSequence sequence) async {
    final String? payload;
    try {
      payload = await sequence.run(() => storage.read(StorageKey.localProfile));
    } on OperationAborted {
      rethrow;
    } catch (error, stackTrace) {
      _fail(ProfileFailureReason.read, error, stackTrace);
    }
    if (payload == null) return null;

    try {
      final record = StoredProfileDto.decode(payload);
      return StoredProfileMapper.toDomain(record);
    } catch (error, stackTrace) {
      _fail(ProfileFailureReason.corrupt, error, stackTrace);
    }
  }

  @override
  OperationRequest<void> save(LocalProfile profile) =>
      OperationSequence().start((sequence) => _save(sequence, profile));

  Future<void> _save(OperationSequence sequence, LocalProfile profile) async {
    try {
      await sequence.run(
        () => storage.write(
          StorageKey.localProfile,
          StoredProfileMapper.fromDomain(profile).encode(),
        ),
      );
    } on OperationAborted {
      rethrow;
    } catch (error, stackTrace) {
      _fail(ProfileFailureReason.write, error, stackTrace);
    }
  }

  static Never _fail(
    ProfileFailureReason reason,
    Object error,
    StackTrace stackTrace,
  ) {
    final cause = error is StorageAccessException ? error.cause : error;
    Error.throwWithStackTrace(
      ProfileException(reason, cause: cause),
      stackTrace,
    );
  }
}
