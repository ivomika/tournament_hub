import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:shared_preferences_platform_interface/types.dart';
import 'package:tournament_app/domain/domain.dart';
import 'package:tournament_app/infrastructure/profile/adapters/stored_profile_adapter.dart';
import 'package:tournament_app/infrastructure/base/storage/contract/key_value_storage.dart';
import 'package:tournament_app/infrastructure/base/storage/adapters/preferences_key_value_storage_adapter.dart';

void main() => _PreferencesTests.run();

abstract final class _PreferencesTests {
  static const _profileKey = 'tournament_hub.local_profile';
  static const _options = SharedPreferencesOptions();

  static void run() {
    test(
      'actual Async adapter restores values and sees external changes',
      () async {
        _install(InMemorySharedPreferencesAsync.empty());
        final original = PreferencesKeyValueStorageAdapter();
        expect(await original.read(StorageKey.localProfile).result, isNull);
        await original.write(StorageKey.localProfile, 'first').result;
        final reopened = PreferencesKeyValueStorageAdapter();
        expect(await reopened.read(StorageKey.localProfile).result, 'first');
        await reopened.write(StorageKey.localProfile, 'second').result;
        expect(await original.read(StorageKey.localProfile).result, 'second');
      },
    );

    test('profile writes the v1 schema at the existing key', _persistedProfile);

    test(
      'native failure reaches the repository as a typed read error',
      () async {
        final platform = _FailingPreferences.empty();
        _install(platform);
        await expectLater(
          StoredProfileAdapter(storage: PreferencesKeyValueStorageAdapter())
              .read()
              .result,
          throwsA(
            isA<ProfileException>()
                .having(
                  (failure) => failure.reason,
                  'reason',
                  ProfileFailureReason.read,
                )
                .having(
                  (failure) => failure.cause,
                  'native cause',
                  same(platform.failure),
                ),
          ),
        );
      },
    );

    test(
      'cancelled native write may commit but never delivers late success',
      () async {
        final platform = _PendingWritePreferences.empty();
        _install(platform);
        final storage = PreferencesKeyValueStorageAdapter();
        final scope = OperationScope();
        final results = _WriteResults();
        final operation = scope.run<void>(
          request: () => storage.write(StorageKey.localProfile, 'committed'),
          onResult: results.accept,
          onError: results.fail,
        );
        await scope.close();
        expect(await operation.result, isA<OperationCancelled<void>>());
        platform.writeGate.complete();
        await platform.finished.future;
        expect(await storage.read(StorageKey.localProfile).result, 'committed');
        expect(results.deliveries, 0);
        expect(results.errors, isEmpty);
      },
    );

    test('blank persisted name is incomplete without losing the ID', () async {
      final profile = await _readPersistedProfile(
        '{"version":1,"id":"6fa459ea-ee8a-4ca4-894e-db77e160355e","name":"   "}',
      );
      expect(profile?.isComplete, isFalse);
      expect(profile?.id.value.value, '6fa459ea-ee8a-4ca4-894e-db77e160355e');
    });

    test(
      'missing persisted name is incomplete without losing the ID',
      () async {
        final profile = await _readPersistedProfile(
          '{"version":1,"id":"6fa459ea-ee8a-4ca4-894e-db77e160355e"}',
        );
        expect(profile?.isComplete, isFalse);
        expect(profile?.id.value.value, '6fa459ea-ee8a-4ca4-894e-db77e160355e');
      },
    );

    test(
      'unknown schema or missing ID is never treated as a new profile',
      () async {
        for (final payload in [
          '{"version":2,"id":"6fa459ea-ee8a-4ca4-894e-db77e160355e","name":"Иван"}',
          '{"version":1,"name":"Иван"}',
          '{"version":1,"id":"broken","name":"Иван"}',
        ]) {
          await expectLater(
            _readPersistedProfile(payload),
            throwsA(
              isA<ProfileException>().having(
                (failure) => failure.reason,
                'reason',
                ProfileFailureReason.corrupt,
              ),
            ),
          );
        }
      },
    );
  }

  static Future<void> _persistedProfile() async {
    const identifier = '6fa459ea-ee8a-4ca4-894e-db77e160355e';
    final platform = InMemorySharedPreferencesAsync.empty();
    _install(platform);
    final repository = StoredProfileAdapter(
      storage: PreferencesKeyValueStorageAdapter(),
    );

    for (final name in <String?>['Иван', null]) {
      await repository
          .save(
            LocalProfile(
              id: ProfileId(UniqueIdentifier(identifier)),
              name: name == null ? null : ProfileName(name),
            ),
          )
          .result;
      final payload = await platform.getString(_profileKey, _options);
      expect(payload, isNotNull, reason: 'Profile must use $_profileKey');
      final Object? fields = jsonDecode(payload!);
      expect(fields, {'version': 1, 'id': identifier, 'name': name});
    }
  }

  static Future<LocalProfile?> _readPersistedProfile(String payload) async {
    final platform = InMemorySharedPreferencesAsync.empty();
    _install(platform);
    await platform.setString(_profileKey, payload, _options);
    return StoredProfileAdapter(storage: PreferencesKeyValueStorageAdapter())
        .read()
        .result;
  }

  static void _install(SharedPreferencesAsyncPlatform platform) {
    final previous = SharedPreferencesAsyncPlatform.instance;
    SharedPreferencesAsyncPlatform.instance = platform;
    addTearDown(() => SharedPreferencesAsyncPlatform.instance = previous);
  }
}

final class _FailingPreferences extends InMemorySharedPreferencesAsync {
  _FailingPreferences.empty() : super.empty();

  final failure = StateError('Native store unavailable');

  @override
  Future<String?> getString(String key, SharedPreferencesOptions options) =>
      Future.error(failure);
}

final class _PendingWritePreferences extends InMemorySharedPreferencesAsync {
  _PendingWritePreferences.empty() : super.empty();

  final Completer<void> writeGate = Completer();
  final Completer<void> finished = Completer();

  @override
  Future<bool> setString(
    String key,
    String value,
    SharedPreferencesOptions options,
  ) async {
    await writeGate.future;
    final result = await super.setString(key, value, options);
    finished.complete();
    return result;
  }
}

final class _WriteResults {
  int deliveries = 0;
  final List<Object> errors = [];

  void accept(void value) => deliveries++;

  void fail(Object error, StackTrace stackTrace) => errors.add(error);
}
