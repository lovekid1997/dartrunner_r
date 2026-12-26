import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'dart:async';
import 'models.dart';
import 'models.dart' as m show Model, Kind;

part 'parameters.g.dart';

@riverpod
int one(Ref ref, int a) => a;

@riverpod
int optional(Ref ref, [int a = 1, String? b, List<int> c = const [1, 2]]) => a;

@riverpod
int mixed(Ref ref, int a, String b, [double c = 0.5]) => a;

@riverpod
int named(
  Ref ref,
  int first, {
  required String second,
  int third = limit,
  Model fourth = const Model(3),
  Model fifth = Model.zero,
  m.Kind kind = m.Kind.b,
  String quote = 'it\'s "x" \$1',
  Map<String, List<int>> map = const <String, List<int>>{'a': [1]},
}) =>
    first;

@riverpod
int types(
  Ref ref,
  dynamic a,
  Object? b,
  c,
  void Function(int x, {String? y}) d,
  Callback e,
  Pair<int> f,
  (int, {String z}) g,
  m.Model h,
  Future<int> i,
  FutureOr<String?> j,
  int Function()? k,
  T Function<T extends num>(T) l,
  Type m2,
  Never? n,
) =>
    1;

@riverpod
int oldStyle(Ref ref, int callback(String s), {void other()?}) => 1;

@riverpod
int finals(Ref ref, final int a, {final String? b}) => 1;

@Riverpod(keepAlive: true)
Future<String> kept(Ref ref, {int? id}) async => '';

@riverpod
Stream<int> streamed(Ref ref, int hash, String provider) async* {}

@riverpod
Raw<Future<int>> rawFamily(Ref ref, int a) async => 1;

@riverpod
class Family extends _$Family {
  @override
  int build(int a, {String b = 'x', required Model c}) => a;
}

@riverpod
class AsyncFamily extends _$AsyncFamily {
  @override
  FutureOr<Model> build(m.Model? model, [int count = limit + 1]) => model!;

  void method() => ref.watch(oneProvider(1));
}

@Riverpod(keepAlive: true)
class StreamFamily extends _$StreamFamily {
  @override
  Stream<Kind> build(Set<Kind> kinds) async* {}
}

@riverpod
class UntypedFamily extends _$UntypedFamily {
  @override
  build(a, [b]) => 1;
}
