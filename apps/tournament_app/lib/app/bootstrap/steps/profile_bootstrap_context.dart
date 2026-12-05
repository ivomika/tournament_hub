import 'package:tournament_app/app/composition/dependencies/app_loggers.dart';
import 'package:tournament_app/app/composition/lifecycle/app_profile_session.dart';

/// Промежуточный результат запуска, из которого создаётся навигационная сессия.
final class ProfileBootstrapContext {
  /// Объединяет логгеры и подготовленную сессию профиля.
  const ProfileBootstrapContext({required this.loggers, required this.profile});

  /// Тот же набор логгеров, который был установлен на стадии подготовки.
  final AppLoggers loggers;

  /// Сессия профиля, готовая для маршрутов регистрации и редактирования.
  final AppProfileSession profile;
}
