part of 'package:tournament_app/presentation/widgetbook/foundation/spacing/application/application_use_case.dart';

/// Показывает воспроизводимое состояние системы отступов при заданных входных данных.
class SpacingApplicationFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец системы отступов для визуального сценария.
  const SpacingApplicationFixture({super.key});
  @override
  Widget build(BuildContext context) => AppSurface(
    child: AppIdentity(
      primary: 'Иван',
      initials: 'И',
      secondary: FoundationLocalizations.of(context).participantDescription,
    ),
  );
}
