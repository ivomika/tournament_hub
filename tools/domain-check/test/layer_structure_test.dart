import 'dart:io';

import 'package:tournament_domain_check/state_type_boundaries.dart';

import '../bin/check_flutter_architecture.dart';

Future<void> main() async {
  final cases = [
    (
      label: 'app may import platform',
      files: {
        'lib/app/composition/dependencies/device.dart':
            "import 'package:fixture/platform/usb/contract/usb.dart';",
        'lib/platform/usb/contract/usb.dart': '',
      },
      rule: null,
    ),
    (
      label: 'presentation cannot import platform',
      files: {
        'lib/presentation/controller/usb/device.dart':
            "import 'package:fixture/platform/usb/contract/usb.dart';",
        'lib/platform/usb/contract/usb.dart': '',
      },
      rule: 'R-003.e',
    ),
    (
      label: 'runtime consumes domain through its public barrel',
      files: {
        'lib/domain/domain.dart':
            "export 'package:fixture/domain/profile/models/name.dart';",
        'lib/domain/profile/models/name.dart': 'class Name {}',
        'lib/presentation/state/profile/profile_state.dart':
            "import 'package:fixture/domain/domain.dart';",
      },
      rule: null,
    ),
    (
      label: 'cross-layer domain leaf import is rejected',
      files: {
        'lib/domain/profile/models/name.dart': 'class Name {}',
        'lib/presentation/state/profile/profile_state.dart':
            "import 'package:fixture/domain/profile/models/name.dart';",
      },
      rule: 'R-003.e',
    ),
    (
      label: 'unknown app bucket is rejected',
      files: {'lib/app/profile/session.dart': 'class Session {}'},
      rule: 'R-003.i',
    ),
    (
      label: 'domain base cannot depend on a business block',
      files: {
        'lib/domain/base/models/value.dart':
            "import 'package:fixture/domain/profile/models/name.dart';",
        'lib/domain/profile/models/name.dart': 'class Name {}',
      },
      rule: 'R-003.i',
    ),
    (
      label: 'Port suffix belongs to domain interfaces',
      files: {
        'lib/infrastructure/profile/adapters/profile_port.dart':
            'class ProfilePort {}',
      },
      rule: 'R-003.i',
    ),
    (
      label: 'unrelated public classes cannot share a file',
      files: {
        'lib/domain/profile/models/name.dart': 'class Name {} class Alias {}',
      },
      rule: 'R-001',
    ),
    (
      label: 'one sealed family and private helpers may share a file',
      files: {
        'lib/domain/profile/models/outcome.dart':
            'sealed class Outcome {} final class Success extends Outcome {} '
            'class _Helper {}',
      },
      rule: null,
    ),
    (
      label: 'state root must be sealed',
      files: {
        'lib/presentation/state/app/app_state.dart':
            "abstract class AppState { int get count; }",
      },
      rule: 'R-003.i',
    ),
    (
      label: 'state root with a single implementation is allowed',
      files: {
        'lib/presentation/state/app/app_state.dart':
            "sealed class AppState { int get count; } final class _Snapshot extends AppState { int get count => 0; }",
      },
      rule: null,
    ),
    (
      label: 'phase is read through the state contract',
      files: {
        'lib/presentation/state/app/app_state.dart':
            "sealed class AppState { AppPhase get phase; } enum AppPhase { error } final class AppErrorState extends AppState { AppPhase get phase => AppPhase.error; }",
        'lib/presentation/screens/app/screen.dart':
            "import 'package:fixture/presentation/state/app/app_state.dart'; class Screen { bool failed(AppState state) => state.phase == AppPhase.error; }",
      },
      rule: null,
    ),
    (
      label: 'state casts are forbidden',
      files: {
        'lib/presentation/state/app/app_state.dart':
            "sealed class AppState { AppPhase get phase; } enum AppPhase { error } final class AppErrorState extends AppState { AppPhase get phase => AppPhase.error; }",
        'lib/presentation/screens/app/screen.dart':
            "import 'package:fixture/presentation/state/app/app_state.dart'; class Screen { AppErrorState unwrap(AppState state) => state as AppErrorState; }",
      },
      rule: 'R-003.i',
    ),
    (
      label: 'state subtype tests are forbidden',
      files: {
        'lib/presentation/state/app/app_state.dart':
            "sealed class AppState { AppPhase get phase; } enum AppPhase { error } final class AppErrorState extends AppState { AppPhase get phase => AppPhase.error; }",
        'lib/presentation/screens/app/screen.dart':
            "import 'package:fixture/presentation/state/app/app_state.dart'; class Screen { bool failed(AppState state) => state is AppErrorState; }",
      },
      rule: 'R-003.i',
    ),
    (
      label: 'negative state subtype tests are forbidden',
      files: {
        'lib/presentation/state/app/app_state.dart':
            "sealed class AppState { AppPhase get phase; } enum AppPhase { error } final class AppErrorState extends AppState { AppPhase get phase => AppPhase.error; }",
        'lib/presentation/screens/app/screen.dart':
            "import 'package:fixture/presentation/state/app/app_state.dart'; class Screen { bool ready(AppState state) => state is! AppErrorState; }",
      },
      rule: 'R-003.i',
    ),
    (
      label: 'runtimeType cannot identify state phase',
      files: {
        'lib/presentation/state/app/app_state.dart':
            "sealed class AppState { AppPhase get phase; } enum AppPhase { error } final class AppErrorState extends AppState { AppPhase get phase => AppPhase.error; }",
        'lib/presentation/screens/app/screen.dart':
            "import 'package:fixture/presentation/state/app/app_state.dart'; class Screen { bool failed(AppState state) => state.runtimeType == AppErrorState; }",
      },
      rule: 'R-003.i',
    ),
    (
      label: 'object patterns cannot identify state phase',
      files: {
        'lib/presentation/state/app/app_state.dart':
            "sealed class AppState { AppPhase get phase; } enum AppPhase { error } final class AppErrorState extends AppState { AppPhase get phase => AppPhase.error; }",
        'lib/presentation/screens/app/screen.dart':
            "import 'package:fixture/presentation/state/app/app_state.dart'; class Screen { bool failed(AppState state) => switch (state) { AppErrorState() => true, _ => false }; }",
      },
      rule: 'R-003.i',
    ),
    (
      label: 'switch can inspect a phase field',
      files: {
        'lib/presentation/state/app/app_state.dart':
            "sealed class AppState { AppPhase get phase; } enum AppPhase { error } final class AppErrorState extends AppState { AppPhase get phase => AppPhase.error; }",
        'lib/presentation/screens/app/screen.dart':
            "import 'package:fixture/presentation/state/app/app_state.dart'; class Screen { bool failed(AppState state) => switch (state.phase) { AppPhase.error => true }; }",
      },
      rule: null,
    ),
    (
      label: 'type tests on an unrelated object remain valid',
      files: {
        'lib/presentation/state/app/app_state.dart':
            "sealed class AppState { AppPhase get phase; } enum AppPhase { error } final class AppErrorState extends AppState { AppPhase get phase => AppPhase.error; }",
        'lib/presentation/screens/app/screen.dart':
            "import 'package:fixture/presentation/state/app/app_state.dart'; class Screen { bool empty(Object value) => value is String && value.isEmpty; }",
      },
      rule: null,
    ),
  ];
  cases.add((
    label: 'casts on unrelated types remain valid',
    files: {
      'lib/presentation/state/app/app_state.dart':
          'sealed class AppState {} final class AppErrorState extends AppState {}',
      'lib/presentation/screens/app/screen.dart':
          'class Screen { String readLabel(Object value) => value as String; }',
    },
    rule: null,
  ));
  cases.add((
    label: 'casts from state to other types are forbidden',
    files: {
      'lib/presentation/state/app/app_state.dart': 'sealed class AppState {}',
      'lib/presentation/screens/app/screen.dart':
          "import 'package:fixture/presentation/state/app/app_state.dart'; "
          'class Screen { Object readValue(AppState state) => state as Object; }',
    },
    rule: 'R-003.i',
  ));
  cases.add((
    label: 'runtime type and patterns on unrelated values remain valid',
    files: {
      'lib/presentation/state/app/app_state.dart': 'sealed class AppState {}',
      'lib/presentation/screens/app/screen.dart':
          'class Screen { bool matches(Object value) => '
          'value is! int && value.runtimeType == String && '
          '(switch (value) { String() => true, _ => false }); }',
    },
    rule: null,
  ));
  cases.add((
    label: 'Flutter widget lifecycle State is allowed',
    files: {
      'lib/presentation/screens/app/app_screen.dart':
          "import 'package:flutter/widgets.dart'; "
          'class _AppWidgetState extends State<StatefulWidget> {}',
    },
    rule: null,
  ));
  cases.add((
    label: 'domain models ending in State are outside the presentation rule',
    files: {
      'lib/domain/profile/models/profile_state.dart': 'class ProfileState {}',
    },
    rule: null,
  ));
  cases.add((
    label: 'ordinary presentation class without State suffix is allowed',
    files: {
      'lib/presentation/screens/app/title_model.dart': 'class TitleModel {}',
    },
    rule: null,
  ));
  cases.add((
    label: 'inferred subtype without the suffix still belongs to State',
    files: {
      'lib/presentation/state/app/app_state.dart':
          'sealed class AppState {} final class Snapshot extends AppState {}',
      'lib/presentation/screens/app/screen.dart':
          "import 'package:fixture/presentation/state/app/app_state.dart'; "
          'class Screen { Type inspect() { final value = Snapshot(); '
          'return value.runtimeType; } }',
    },
    rule: 'R-003.i',
  ));
  cases.add((
    label: 'domain State suffix does not restrict operations',
    files: {
      'lib/presentation/state/app/app_state.dart': 'sealed class AppState {}',
      'lib/domain/profile/models/profile_state.dart':
          'class ProfileState { Type readType() => this.runtimeType; }',
    },
    rule: null,
  ));
  final mismatches = <String>[];
  for (final scenario in cases) {
    final findings = inspect(scenario.files, 'fixture');
    if (scenario.files.containsKey(
      'lib/presentation/state/app/app_state.dart',
    )) {
      findings.addAll(await _inspectTypes(scenario.files));
    }
    final rule = scenario.rule;
    final accepted = rule == null
        ? findings.isEmpty
        : findings.any((finding) => finding.contains('$rule:'));
    if (!accepted) {
      mismatches.add('${scenario.label}: expected $rule, got $findings');
    }
  }
  if (mismatches.isNotEmpty) {
    throw StateError(mismatches.join('\n'));
  }
}

Future<List<String>> _inspectTypes(Map<String, String> sources) async {
  final root = Directory.systemTemp.createTempSync('state-check-');
  try {
    final config = File('${root.path}/.dart_tool/package_config.json');
    config.parent.createSync();
    config.writeAsStringSync(
      '{"configVersion":2,"packages":[{"name":"fixture",'
      '"rootUri":"../","packageUri":"lib/","languageVersion":"3.11"}]}',
    );
    for (final entry in sources.entries) {
      final source = File('${root.path}/${entry.key}');
      source.parent.createSync(recursive: true);
      source.writeAsStringSync(entry.value);
    }
    return await StateTypeBoundaries.inspect(root.path, sources.keys);
  } finally {
    root.deleteSync(recursive: true);
  }
}
