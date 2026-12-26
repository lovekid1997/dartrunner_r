/**
 * Windows line ends.
 */
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'windows.g.dart';

/**
 * One
 */
@riverpod
int windows(WindowsRef ref) => 1;

class Base {
  Future<int> build() async => 1;
}

@riverpod
class Inherited extends Base {
  build() async => 1;
}
