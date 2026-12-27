/// Since 4.0.10, the types of riverpod have the prefix of their import.
library;

import 'package:riverpod_annotation/riverpod_annotation.dart' as r;

part 'aliased.g.dart';

@r.riverpod
int sync(r.Ref ref) => 1;

@r.riverpod
Future<int> future(r.Ref ref, int id, {String? name}) async => id;

@r.Riverpod(keepAlive: true)
Stream<int> stream(r.Ref ref) async* {}

@r.riverpod
int generic<T extends num>(r.Ref ref, T value) => 1;

@r.Riverpod(dependencies: [])
class Scoped extends _$Scoped {
  @override
  int build();
}

@r.Riverpod(dependencies: [Scoped, sync])
class Notifier extends _$Notifier {
  @override
  int build(int a, int b) => 1;
}

@r.riverpod
class AsyncOf<T> extends _$AsyncOf<T> {
  @override
  Future<T?> build() async => null;
}

@r.riverpod
class Streamed extends _$Streamed {
  @override
  Stream<int> build() async* {}
}

@r.Riverpod(dependencies: [Scoped])
external int scoped(r.Ref ref);
