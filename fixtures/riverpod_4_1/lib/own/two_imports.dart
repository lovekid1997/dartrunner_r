// The first import that has a name gives its prefix.

import 'package:riverpod/riverpod.dart' as base;
import 'package:riverpod_annotation/riverpod_annotation.dart' as r;

part 'two_imports.g.dart';

@r.riverpod
Future<int> both(base.Ref ref) async => 1;

@r.riverpod
class Both extends _$Both {
  @override
  int build(int id) => 1;
}
