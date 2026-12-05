import 'package:flutter/foundation.dart';

/// Данные о версии приложения и состоянии блока правил.
@immutable
sealed class AboutScreenState {
  /// Создаёт неизменяемый снимок данных раздела сведений о приложении.
  const factory AboutScreenState({
    required String version,
    required bool rulesExpanded,
  }) = _AboutScreenState;

  const AboutScreenState._({
    required this.version,
    required this.rulesExpanded,
  });

  /// Номер версии приложения в пользовательском представлении.
  final String version;

  /// Указывает, видимо ли дополнительное содержимое секции.
  final bool rulesExpanded;
}

final class _AboutScreenState extends AboutScreenState {
  const _AboutScreenState({
    required super.version,
    required super.rulesExpanded,
  }) : super._();
}
