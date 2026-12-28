import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'class_constants.g.dart';

/// Annotations that are constants of the class itself.
@riverpod
class ClassConstants extends _$ClassConstants {
  static const old = Deprecated('old');
  static const other = Deprecated('b');

  @override
  int build(@old int a, {@other int b = 1}) => a;
}
