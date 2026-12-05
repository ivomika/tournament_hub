import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/screens/profile_edit/profile_edit_screen.dart';
import 'package:tournament_app/presentation/state/profile_edit/profile_edit_state.dart';
export 'package:tournament_app/presentation/state/profile_edit/profile_edit_state.dart';

/// Показывает воспроизводимое состояние редактирования имени профиля при заданных входных данных.
class ProfileEditFixture extends StatefulWidget {
  /// Создаёт воспроизводимый образец редактирования имени профиля для визуального сценария.
  const ProfileEditFixture({
    required this.phase,
    this.name = 'Иван Михайлов',
    super.key,
  });

  /// Текущая фаза сценария, по которой экран выбирает доступные действия и подсказки.
  final ProfileEditPhase phase;

  /// Имя, которое показывается в данном представлении.
  final String name;
  @override
  State<ProfileEditFixture> createState() => _FixtureState();
}

class _FixtureState extends State<ProfileEditFixture> {
  late final controller = TextEditingController(text: widget.name);
  void action() {}
  void changed(String value) {}
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ProfileEditScreen(
    state: ProfileEditScreenState(phase: widget.phase, name: widget.name),
    nameController: controller,
    onBack: action,
    onSave: action,
    onNameChanged: changed,
  );
}
