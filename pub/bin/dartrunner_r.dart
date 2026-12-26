import 'dart:ffi' show Abi;
import 'dart:io';
import 'dart:isolate';

/// The program for each supported system, in `lib/src/`.
const Map<Abi, String> _programs = <Abi, String>{
  Abi.linuxArm64: 'linux_arm64/drr',
  Abi.linuxX64: 'linux_x64/drr',
  Abi.macosArm64: 'macos_arm64/drr',
  Abi.windowsX64: 'windows_x64/drr.exe',
};

/// Runs the native program of this package with the same arguments.
Future<void> main(List<String> arguments) async {
  final String? path = _programs[Abi.current()];
  if (path == null) {
    stderr.writeln(
      'dartrunner_r supports only macOS on Apple silicon, Linux on x64 and '
      'arm64, and Windows on x64, not ${Abi.current()}.',
    );
    exit(64);
  }
  final Uri? program = await Isolate.resolvePackageUri(
    Uri.parse('package:dartrunner_r/src/$path'),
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
