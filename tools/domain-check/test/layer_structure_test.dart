import '../bin/check_flutter_architecture.dart';

void main() {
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
  ];
  final mismatches = <String>[];
  for (final scenario in cases) {
    final findings = inspect(scenario.files, 'fixture');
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
