import 'package:tournament_app/app/navigation/coordination/navigation_entry_id.dart';
import 'package:tournament_app/app/navigation/routes/app_routes.dart';

/// Доступность основного приложения с учётом состояния локального профиля.
enum NavigationProfileStatus {
  /// Локальный профиль готов либо сессия работает без профиля.
  ready,

  /// Профиль отсутствует или ещё не заполнен.
  registrationRequired,
}

/// Состояние сохранения, от которого зависит возможность выхода из редактора.
enum NavigationProfileEditStatus {
  /// Редактор не выполняет сохранение.
  idle,

  /// Сохранение ещё идёт; выход может быть заблокирован.
  saving,

  /// Успешная запись позволяет вернуться к обновлённому профилю.
  saved,
}

/// Снимок навигации, по которому guard проверяет допустимость эффекта.
final class NavigationContext {
  /// Фиксирует активную запись и её ревизию с состоянием профиля.
  const NavigationContext({
    required this.currentRoute,
    required this.entryId,
    required this.revision,
    required this.initialized,
    required this.canPop,
    this.profileStatus = NavigationProfileStatus.ready,
    this.profileEditStatus = NavigationProfileEditStatus.idle,
    this.previousRoute,
  });

  /// Тип текущего маршрута, определяющий доступные действия.
  final AppRoute currentRoute;

  /// Активная запись, с которой должен совпасть источник намерения.
  final NavigationEntryId entryId;

  /// Версия стека для обнаружения изменений между проверкой и применением перехода.
  final int revision;

  /// Признак завершения подготовки основной навигации.
  final bool initialized;

  /// Признак наличия предыдущей записи для возврата.
  final bool canPop;

  /// Требование регистрации перед открытием основных экранов.
  final NavigationProfileStatus profileStatus;

  /// Текущая фаза редактора, значимая для допуска перехода.
  final NavigationProfileEditStatus profileEditStatus;

  /// Маршрут непосредственно под активным. Null означает отсутствие предыдущей записи.
  final AppRoute? previousRoute;
}
