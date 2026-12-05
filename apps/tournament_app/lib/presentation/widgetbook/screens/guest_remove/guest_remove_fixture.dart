import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/l10n/generated/foundation_localizations.dart';
import 'package:tournament_app/presentation/screens/guest_remove/guest_remove_screen.dart';
import 'package:tournament_app/presentation/state/guest_remove/guest_remove_state.dart';

/// Показывает воспроизводимое состояние удаления гостя при заданных входных данных.
class GuestRemoveFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец удаления гостя для визуального сценария.
  const GuestRemoveFixture({super.key});

  /// Оставляет кнопку активной в примере без побочных эффектов при нажатии.
  static void action() {}
  @override
  Widget build(BuildContext context) => GuestRemoveScreen(
    state: GuestRemoveScreenState(
      description: FoundationLocalizations.of(context).screenRemoveGuestNote,
    ),
    onConfirm: null,
    onCancel: action,
  );
}
