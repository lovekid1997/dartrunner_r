import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'names2.g.dart';

@Riverpod(dependencies: [])
int elsewhere(Ref ref) => 1;

@Riverpod(dependencies: [elsewhere])
class Elsewhere extends _$Elsewhere {
  @override
  int build(String s) => 1;
}
