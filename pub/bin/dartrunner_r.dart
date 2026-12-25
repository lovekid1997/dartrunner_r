import 'dart:ffi' show Abi;
import 'dart:io';
import 'dart:isolate';

/// The folder of the program for each supported system.
const Map<Abi, String> _folders = <Abi, String>{
  Abi.linuxArm64: 'linux_arm64',
  Abi.linuxX64: 'linux_x64',
  Abi.macosArm64: 'macos_arm64',
};

/// Runs the native program of this package with the same arguments.
Future<void> main(List<String> arguments) async {
  final String? folder = _folders[Abi.current()];
  if (folder == null) {
    stderr.writeln(
      'dartrunner_r supports only macOS on Apple silicon and Linux on x64 and '
      'arm64, not ${Abi.current()}.',
    );
    exit(64);
  }
  final Uri? program = await Isolate.resolvePackageUri(
    Uri.parse('package:dartrunner_r/src/$folder/drr'),
  );
  if (program == null || !File.fromUri(program).existsSync()) {
    stderr.writeln('dartrunner_r is not installed correctly: no $program');
    exit(70);
  }
  final Process process = await Process.start(
    program.toFilePath(),
    arguments,
    environment: <String, String>{
      'DRR_DART_SDK': File(Platform.resolvedExecutable).parent.parent.path,
    },
    mode: ProcessStartMode.inheritStdio,
  );
  exit(await process.exitCode);
}
