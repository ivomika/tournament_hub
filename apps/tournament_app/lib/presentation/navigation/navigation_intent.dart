import 'package:tournament_app/domain/domain.dart';

export 'package:tournament_app/presentation/navigation/navigation_intent_sink.dart';

part 'package:tournament_app/presentation/navigation/home/intent/open_profile_intent.dart';
part 'package:tournament_app/presentation/navigation/profile/intent/open_profile_edit_intent.dart';
part 'package:tournament_app/presentation/navigation/profile_edit/intent/profile_name_saved_intent.dart';
part 'package:tournament_app/presentation/navigation/home/intent/open_tournament_intent.dart';
part 'package:tournament_app/presentation/navigation/bootstrap/intent/bootstrap_completed_intent.dart';
part 'package:tournament_app/presentation/navigation/registration/intent/profile_registered_intent.dart';
part 'package:tournament_app/presentation/navigation/shared/intent/back_requested_intent.dart';

/// Типизированный запрос перехода, который проверяет навигация приложения.
sealed class NavigationIntent {
  /// Создаёт базовый запрос для конкретного навигационного намерения.
  const NavigationIntent();
}
