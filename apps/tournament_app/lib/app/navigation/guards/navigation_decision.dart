import 'package:tournament_app/app/navigation/coordination/navigation_entry_id.dart';
import 'package:tournament_app/app/navigation/effects/navigation_effect.dart';

/// Ответ guard о допустимости перехода из текущей записи.
sealed class NavigationDecision {
  /// Инициализирует общий контракт ответа guard.
  const NavigationDecision();
}

/// Переход разрешён для конкретной записи и ревизии контекста.
final class NavigationAllowed extends NavigationDecision {
  /// Закрепляет эффект и проверенный контекст для повторной сверки исполнителем.
  const NavigationAllowed(this.effect, this.entryId, this.revision);

  /// Эффект, выполнение которого разрешено guard.
  final NavigationEffect effect;

  /// Проверенная запись, при смене которой разрешение теряет силу.
  final NavigationEntryId entryId;

  /// Ревизия, по которой принималось решение.
  final int revision;
}

/// Условия, при которых guard отказал в переходе.
enum NavigationRejection {
  /// Запрос повторяет уже открытое назначение.
  alreadyAtDestination,

  /// Навигация недоступна до подготовки приложения.
  notInitialized,

  /// Переход несовместим с текущей записью или состоянием.
  unavailable,
}

/// Запрошенный переход недоступен по указанной причине.
final class NavigationDenied extends NavigationDecision {
  /// Возвращает типизированную причину отказа без побочных эффектов.
  const NavigationDenied(this.reason);

  /// Причина отказа, доступная координатору.
  final NavigationRejection reason;
}
