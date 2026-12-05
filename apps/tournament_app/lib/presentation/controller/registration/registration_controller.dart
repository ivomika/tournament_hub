import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:tournament_app/domain/domain.dart';
import 'package:tournament_app/presentation/navigation/navigation_feedback.dart';
import 'package:tournament_app/presentation/navigation/navigation_intent.dart';
import 'package:tournament_app/presentation/state/registration/registration_state.dart';

/// Управляет вводом имени и подтверждением первого профиля на устройстве.
final class RegistrationController implements Listenable {
  /// Привязывает регистрацию и её переход к одной записи навигации.
  RegistrationController({
    required this._registerProfile,
    required this._navigation,
  });

  final RegisterProfileUseCase _registerProfile;
  final NavigationIntentSink _navigation;
  final OperationScope _operations = OperationScope();
  final ValueNotifier<RegistrationScreenState> _state = ValueNotifier(
    const RegistrationScreenState(),
  );
  Future<void>? _submitting;
  Future<void>? _closing;
  ManagedOperation<NavigationFeedback>? _transition;

  /// Текущий черновик имени и фаза регистрации для отображения.
  RegistrationScreenState get state => _state.value;

  @override
  void addListener(VoidCallback listener) => _state.addListener(listener);

  @override
  void removeListener(VoidCallback listener) => _state.removeListener(listener);

  /// Обновляет черновик, если подтверждение сейчас не выполняется.
  void nameChanged(String name) {
    _operations.run<void>(
      request: () => OperationRequest(
        result: Future.sync(() {
          if (!state.busy) _state.value = RegistrationScreenState(name: name);
        }),
        onCancel: _release,
      ),
      onResult: _ignore,
      onError: _report,
    );
  }

  /// Подтверждает имя и ожидает перехода после записи профиля.
  ///
  /// Повторная отправка во время операции ожидает тот же результат.
  Future<void> submit() {
    final submitting = _submitting;
    if (submitting != null) return submitting;
    final completion = Completer<void>();
    _submitting = completion.future;
    completion.complete(_submit());
    return completion.future;
  }

  Future<void> _submit() async {
    try {
      final operation = _operations.run<LocalProfile>(
        request: _registrationRequest,
        onResult: _registered,
        onError: _failed,
      );
      final result = await operation.result;
      if (result is OperationCompleted<LocalProfile>) {
        await _transition?.result;
      }
    } finally {
      _submitting = null;
    }
  }

  OperationRequest<LocalProfile> _registrationRequest() {
    _state.value = RegistrationScreenState(
      name: state.name,
      phase: RegistrationPhase.saving,
    );
    return _registerProfile.start(state.name);
  }

  void _registered(LocalProfile profile) {
    _state.value = RegistrationScreenState(
      name: profile.name!.value,
      phase: RegistrationPhase.completed,
    );
    _transition = _operations.run(
      request: _navigationRequest,
      onResult: _navigationResult,
      onError: _failed,
    );
  }

  OperationRequest<NavigationFeedback> _navigationRequest() => OperationRequest(
    result: _navigation.submit(const ProfileRegisteredIntent()),
    onCancel: _release,
  );

  void _navigationResult(NavigationFeedback feedback) {
    if (feedback is! NavigationAccepted) {
      _state.value = RegistrationScreenState(
        name: state.name,
        phase: RegistrationPhase.saveError,
      );
    }
  }

  void _failed(Object error, StackTrace stackTrace) {
    final invalidName =
        error is ProfileException &&
        error.reason == ProfileFailureReason.invalidName;
    _state.value = RegistrationScreenState(
      name: state.name,
      phase: invalidName
          ? RegistrationPhase.invalidName
          : RegistrationPhase.saveError,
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

  static void _ignore(void result) {}

  static void _report(Object error, StackTrace stackTrace) =>
      Zone.current.handleUncaughtError(error, stackTrace);
}
