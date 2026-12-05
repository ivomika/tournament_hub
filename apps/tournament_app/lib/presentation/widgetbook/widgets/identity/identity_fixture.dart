import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/widgets/identity/app_identity.dart';
import 'package:tournament_app/presentation/design_system/widgets/identity/app_identity_theme.dart';
import 'package:tournament_app/presentation/l10n/generated/foundation_localizations.dart';

/// Показывает воспроизводимое состояние блока имени и аватара участника при заданных входных данных.
class IdentityFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец блока имени и аватара участника для визуального сценария.
  const IdentityFixture({
    this.layout = AppIdentityLayout.inline,
    this.participant = false,
    this.long = false,
    super.key,
  });

  /// Способ размещения элементов в группе.
  final AppIdentityLayout layout;

  /// Показывает вариант идентификации участника вместо варианта персонажа.
  final bool participant;

  /// Подставляет длинное имя в основную строку идентификации.
  final bool long;
  @override
  Widget build(BuildContext context) => AppIdentity(
    primary: long ? 'Александр Константинопольский' : 'Иван',
    initials: 'И',
    secondary: participant
        ? null
        : FoundationLocalizations.of(context).participantDescription,
    layout: layout,
    kind: participant ? AppIdentityKind.participant : AppIdentityKind.character,
  );
}
