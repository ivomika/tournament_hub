import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/l10n/generated/foundation_localizations.dart';
import 'package:tournament_app/presentation/screens/guest_add/guest_add_screen.dart';
import 'package:tournament_app/presentation/state/guest_add/guest_add_state.dart';

/// Показывает воспроизводимое состояние добавления гостя при заданных входных данных.
class GuestAddFixture extends StatefulWidget {
  /// Создаёт воспроизводимый образец добавления гостя для визуального сценария.
  const GuestAddFixture({super.key});
  @override
  State<GuestAddFixture> createState() => _FixtureState();
}

class _FixtureState extends State<GuestAddFixture> {
  final controller = TextEditingController(text: 'Дмитрий');
  void action() {}
  void changed(String value) {}
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => GuestAddScreen(
    state: GuestAddScreenState(
      notice: FoundationLocalizations.of(context).screenGuestBeforeStart,
    ),
    nameController: controller,
    onBack: action,
    onNameChanged: changed,
    onAdd: action,
  );
}
