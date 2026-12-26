import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'annotated.dart';

part 'transitive.g.dart';

@Riverpod(dependencies: [])
int a(Ref ref) => 1;

@Riverpod(dependencies: [a])
int b(Ref ref) => 1;

@Riverpod(dependencies: [a, b, scoped])
int c(Ref ref, int id) => 1;

@Riverpod(dependencies: [c, b, a, Scoped])
class D extends _$D {
  @override
  int build() => 1;
}

@Riverpod(dependencies: [D, D, ScopedFamily, everything])
class E<T> extends _$E<T> {
  @override
  int build(T value) => 1;
}

@Riverpod(dependencies: [E, custom])
Future<int> f(Ref ref) async => 1;
