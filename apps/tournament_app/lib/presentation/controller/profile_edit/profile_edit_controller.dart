import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:tournament_app/domain/domain.dart';
import 'package:tournament_app/presentation/navigation/navigation_feedback.dart';
import 'package:tournament_app/presentation/navigation/navigation_intent.dart';
import 'package:tournament_app/presentation/state/profile_edit/profile_edit_state.dart';

/// Управляет черновиком имени и сохранением изменений профиля.
final class ProfileEditController implements Listenable {
  /// Открывает редактирование с сохранённым именем текущего профиля.
  ProfileEditController({
    required String initialName,
    required this._updateProfile,
    required this._navigation,
  }) : _state = ValueNotifier(
         ProfileEditScreenState(
           name: initialName,
           phase: ProfileEditPhase.editing,
         ),
       );

  final UpdateProfileNameUseCase _updateProfile;
  final NavigationIntentSink _navigation;
  final ValueNotifier<ProfileEditScreenState> _state;
  final OperationScope _operations = OperationScope();
  Future<void>? _saving;
  int _attempt = 0;
  Future<void>? _closing;
  ManagedOperation<NavigationFeedback>? _transition;

  /// Текущий черновик имени и фаза сохранения для отображения.
  ProfileEditScreenState get state => _state.value;

  @override
  void addListener(VoidCallback listener) => _state.addListener(listener);

  @override
  void removeListener(VoidCallback listener) => _state.removeListener(listener);

  /// Обновляет черновик вне активного сохранения.
  void nameChanged(String name) {
    _operations.run<void>(
      request: () => OperationRequest(
        result: Future.sync(() {
          if (!state.busy) {
            _state.value = ProfileEditScreenState(
              name: name,
              phase: ProfileEditPhase.editing,
            );
          }
        }),
        onCancel: _release,
      ),
      onResult: _ignore,
      onError: _report,
    );
  }

  /// Сохраняет черновик и ожидает завершения навигации после записи.
  ///
  /// Одновременные вызовы используют одну операцию сохранения.
  Future<void> save() {
    final saving = _saving;
    if (saving != null) return saving;
    final completion = Completer<void>();
    _saving = completion.future;
    completion.complete(_save());
    return completion.future;
  }

  Future<void> _save() async {
    try {
      final operation = _operations.run<LocalProfile>(
        request: _updateRequest,
        onResult: _saved,
        onError: _failed,
      );
      if (await operation.result is OperationCompleted<LocalProfile>) {
        await _transition?.result;
      }
    } finally {
      _saving = null;
    }
  }

  OperationRequest<LocalProfile> _updateRequest() {
    _state.value = ProfileEditScreenState(
      name: state.name,
      phase: ProfileEditPhase.saving,
    );
    return _updateProfile.start(state.name, attempt: ++_attempt);
  }

  void _saved(LocalProfile profile) {
    _state.value = ProfileEditScreenState(
      name: profile.name!.value,
      phase: ProfileEditPhase.completed,
    );
    _transition = _operations.run(
      request: _savedNavigation,
      onResult: _navigationResult,
      onError: _navigationFailed,
    );
  }

  OperationRequest<NavigationFeedback> _savedNavigation() => OperationRequest(
    result: _navigation.submit(const ProfileNameSavedIntent()),
    onCancel: _release,
  );

  void _navigationResult(NavigationFeedback feedback) {
    if (feedback is! NavigationAccepted) _showNavigationError();
  }

  void _navigationFailed(Object error, StackTrace stackTrace) {
    _showNavigationError();
  }

  void _showNavigationError() {
    _state.value = ProfileEditScreenState(
      name: state.name,
      phase: ProfileEditPhase.navigationError,
    );
  }

  void _failed(Object error, StackTrace stackTrace) {
    final invalid =
        error is ProfileException &&
        error.reason == ProfileFailureReason.invalidName;
    _state.value = ProfileEditScreenState(
      name: state.name,
      phase: invalid
          ? ProfileEditPhase.invalidName
          : ProfileEditPhase.saveError,
    );
  }

  /// Отменяет активные операции и освобождает подписки на состояние.
  Future<void> close() => _closing ??= _close();

  Future<void> _close() async {
    try {
      await _operations.close();
    } finally {
      _state.dispose();
    }
  }

  static Future<void> _release() => Future<void>.value();

  static void _ignore(void value) {}

  static void _report(Object error, StackTrace stackTrace) =>
      Zone.current.handleUncaughtError(error, stackTrace);
}
