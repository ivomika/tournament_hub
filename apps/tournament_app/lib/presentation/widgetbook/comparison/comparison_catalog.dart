import 'package:tournament_app/presentation/widgetbook/widgets/share_link/share_comparison.dart';
import 'package:tournament_app/presentation/widgetbook/components/qr_code/qr_comparison.dart';
import 'package:tournament_app/presentation/widgetbook/widgets/dialog/dialog_comparison.dart';
import 'package:tournament_app/presentation/widgetbook/widgets/bracket_node/bracket_comparison.dart';
import 'package:tournament_app/presentation/widgetbook/widgets/data_table/table_comparison.dart';
import 'package:tournament_app/presentation/widgetbook/components/progress_indicator/progress_comparison.dart';
import 'package:tournament_app/presentation/widgetbook/components/notice/notice_comparison.dart';
import 'package:tournament_app/presentation/widgetbook/widgets/disclosure/disclosure_comparison.dart';
import 'package:tournament_app/presentation/widgetbook/components/status_label/status_comparison.dart';
import 'package:tournament_app/presentation/widgetbook/widgets/section_header/header_comparison.dart';
import 'package:tournament_app/presentation/widgetbook/components/navigation_item/navigation_comparison.dart';
import 'package:tournament_app/presentation/widgetbook/components/metric/metric_comparison.dart';
import 'package:tournament_app/presentation/widgetbook/components/score_choice/score_choice_comparison.dart';
import 'package:tournament_app/presentation/widgetbook/components/score/score_comparison.dart';
import 'package:tournament_app/presentation/widgetbook/components/number_stepper/stepper_comparison.dart';
import 'package:tournament_app/presentation/widgetbook/components/segmented_choice/segmented_comparison.dart';
import 'package:tournament_app/presentation/widgetbook/components/select/select_comparison.dart';
import 'package:tournament_app/presentation/widgetbook/components/field/field_comparison.dart';
import 'package:tournament_app/presentation/widgetbook/foundation/responsive/responsive_comparison.dart';
import 'package:tournament_app/presentation/widgetbook/foundation/motion/motion_comparison.dart';
import 'package:tournament_app/presentation/widgetbook/foundation/elevation/elevation_comparison.dart';
import 'package:tournament_app/presentation/widgetbook/foundation/borders/borders_comparison.dart';
import 'package:tournament_app/presentation/widgetbook/foundation/shape/shape_comparison.dart';
import 'package:tournament_app/presentation/widgetbook/foundation/spacing/spacing_comparison.dart';
import 'package:tournament_app/presentation/widgetbook/foundation/typography/typography_comparison.dart';
import 'package:tournament_app/presentation/widgetbook/foundation/colors/colors_comparison.dart';
import 'package:tournament_app/presentation/widgetbook/widgets/roster_row/roster_comparison.dart';
import 'package:tournament_app/presentation/widgetbook/widgets/identity/identity_comparison.dart';
import 'package:tournament_app/presentation/widgetbook/components/button/button_comparison.dart';
import 'package:tournament_app/presentation/widgetbook/components/surface/surface_comparison.dart';
import 'package:tournament_app/presentation/widgetbook/foundation/icons/icon_comparison.dart';
import 'package:tournament_app/presentation/widgetbook/comparison/comparison_spec.dart';
import 'package:tournament_app/presentation/widgetbook/components/avatar/avatar_comparison.dart';

/// Собирает доступные сценарии сравнения Widgetbook с HTML-прототипом.
abstract final class ComparisonCatalog {
  /// Имена визуальных компонентов в манифесте сравнения.
  static final List<ComparisonSpec> components = [
    ShareComparison.spec,
    QrComparison.spec,
    DialogComparison.spec,
    BracketComparison.spec,
    TableComparison.spec,
    ProgressComparison.spec,
    NoticeComparison.spec,
    DisclosureComparison.spec,
    StatusComparison.spec,
    HeaderComparison.spec,
    NavigationComparison.spec,
    MetricComparison.spec,
    ScoreChoiceComparison.spec,
    ScoreComparison.spec,
    StepperComparison.spec,
    SegmentedComparison.spec,
    SelectComparison.spec,
    FieldComparison.spec,
    ResponsiveComparison.spec,
    MotionComparison.spec,
    ElevationComparison.spec,
    BordersComparison.spec,
    ShapeComparison.spec,
    SpacingComparison.spec,
    ColorsComparison.spec,
    TypographyComparison.spec,
    AvatarComparison.spec,
    IconComparison.spec,
    SurfaceComparison.spec,
    ButtonComparison.spec,
    IdentityComparison.spec,
    RosterComparison.spec,
  ];

  /// Находит описание компонента по его идентификатору в каталоге.
  static ComparisonSpec component(String id) =>
      components.singleWhere((specification) => specification.component == id);
}
