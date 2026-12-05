import 'package:tournament_app/presentation/navigation/navigation_feedback.dart';
import 'package:tournament_app/presentation/navigation/navigation_intent.dart';

/// Принимает намерения от конкретной записи навигации.
abstract interface class NavigationIntentSink {
  /// Запрашивает переход и возвращает подтверждение либо причину отказа.
  Future<NavigationFeedback> submit(NavigationIntent intent);
}
