import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'models.dart' as m;

part 'generics.g.dart';

@riverpod
T plain<T>(Ref ref) => throw UnimplementedError();

@riverpod
Future<List<T>> bounded<T extends num, B extends m.Model?>(Ref ref, T a, {B? b, int c = 1}) async => [];

@riverpod
Stream<T> single<T extends Object>(Ref ref, T a) async* {}

@riverpod
class Generic<T> extends _$Generic<T> {
  @override
  T build() => throw UnimplementedError();
}

@Riverpod(keepAlive: true)
class GenericNotifier<T extends num, K> extends _$GenericNotifier<T, K> {
  @override
  Future<Map<T, K>> build(T first, [K? second]) async => {};
}

@riverpod
class GenericStream<T> extends _$GenericStream<T> {
  @override
  Stream<T> build({required List<T> values}) async* {}
}
