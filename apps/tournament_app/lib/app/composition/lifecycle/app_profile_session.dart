import 'package:flutter/foundation.dart';
import 'package:tournament_app/domain/domain.dart';

/// App-снимок только успешно прочитанного/сохранённого профиля.
final class AppProfileSession implements Listenable {
  /// Создаёт наблюдаемую копию прочитанного профиля и связывает операции с хранилищем.
  factory AppProfileSession({
    required LocalProfile? profile,
    required ProfileRepositoryPort repository,
    required IdentifierGeneratorPort identifiers,
    required ProfileLogger logger,
  }) => AppProfileSession._(profile, repository, identifiers, logger);

  AppProfileSession._(
    LocalProfile? profile,
    ProfileRepositoryPort repository,
    IdentifierGeneratorPort identifiers,
    ProfileLogger logger,
  ) : _profile = ValueNotifier(profile) {
    final observed = _ObservedProfileAdapter(repository, _operations, _accept);
    registration = RegisterProfileUseCase(
      repository: observed,
      identifiers: identifiers,
    );
    updateName = UpdateProfileNameUseCase(
      repository: observed,
      identifiers: identifiers,
      logger: logger,
    );
  }

  final ValueNotifier<LocalProfile?> _profile;
  final OperationScope _operations = OperationScope();
  Future<void>? _closing;

  /// Сценарий регистрации. Успешная запись публикует новый снимок профиля.
  late final RegisterProfileUseCase registration;

  /// Сценарий изменения имени с обновлением снимка после успешного сохранения.
  late final UpdateProfileNameUseCase updateName;

  /// Последнее прочитанное или сохранённое значение. Null означает отсутствие профиля.
  LocalProfile? get profile => _profile.value;

  void _accept(LocalProfile? profile) => _profile.value = profile;

  @override
  void addListener(VoidCallback listener) => _profile.addListener(listener);

  @override
  void removeListener(VoidCallback listener) =>
      _profile.removeListener(listener);

  /// Завершает операции наблюдения и освобождает подписки на снимок.
  Future<void> close() => _closing ??= _close();

  Future<void> _close() async {
    try {
      await _operations.close();
    } finally {
      _profile.dispose();
    }
  }
}

final class _ObservedProfileAdapter implements ProfileRepositoryPort {
  const _ObservedProfileAdapter(this.repository, this.operations, this.accept);

  final ProfileRepositoryPort repository;
  final OperationScope operations;
  final void Function(LocalProfile? profile) accept;

  @override
  OperationRequest<LocalProfile?> read() {
    final reading = operations.run(
      request: repository.read,
      onResult: accept,
      onError: _observe,
    );
    return OperationRequest(result: _value(reading), onCancel: reading.cancel);
  }

  @override
  OperationRequest<void> save(LocalProfile profile) {
    final saving = operations.run<void>(
      request: () => repository.save(profile),
      onResult: (_) => accept(profile),
      onError: _observe,
    );
    return OperationRequest(result: _value(saving), onCancel: saving.cancel);
  }

  static Future<Result> _value<Result>(
    ManagedOperation<Result> operation,
  ) async => switch (await operation.result) {
    OperationCompleted<Result>(:final value) => value,
    OperationFailed<Result>(:final error, :final stackTrace) =>
      Error.throwWithStackTrace(error, stackTrace),
    OperationCancelled<Result>(:final reason) => throw OperationAborted(reason),
  };

  static void _observe(Object error, StackTrace stackTrace) {}
}
