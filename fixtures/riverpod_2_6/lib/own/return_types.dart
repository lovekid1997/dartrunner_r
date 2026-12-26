import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'dart:async';
import 'dart:async' as a;
import 'models.dart' as m;

part 'return_types.g.dart';

typedef Later<T> = Future<T>;
typedef Alias = List<int>;

@riverpod
noType(Ref ref) => 1;

@riverpod
dynamic dynamicType(Ref ref) => 1;

@riverpod
void nothing(Ref ref) {}

@riverpod
int? nullable(Ref ref) => null;

@riverpod
Future<int>? nullableFuture(Ref ref) => null;

@riverpod
Future<int?> futureOfNullable(Ref ref) async => null;

@riverpod
Future future(Ref ref) async {}

@riverpod
Future<void> futureVoid(Ref ref) async {}

@riverpod
FutureOr<List<Map<String, int>>> futureOr(Ref ref) => [];

@riverpod
FutureOr futureOrRaw(Ref ref) => 1;

@riverpod
Stream<(int, {String name})> streamOfRecord(Ref ref) async* {}

@riverpod
Stream stream(Ref ref) async* {}

@riverpod
Raw<Future<int>> raw(Ref ref) async => 1;

@riverpod
Raw<Stream<int>> rawStream(Ref ref) async* {}

@riverpod
Raw<int> rawInt(Ref ref) => 1;

@riverpod
Alias alias(Ref ref) => [];

@riverpod
m.Model prefixed(Ref ref) => m.Model();

@riverpod
Future<m.Model> prefixedFuture(Ref ref) async => m.Model();

@riverpod
int Function(String a, {required int b}) function(Ref ref) => throw '';

@riverpod
(int, String) record(Ref ref) => (1, '');

@riverpod
class ClassNoType extends _$ClassNoType {
  @override
  build() => 1;
}

@riverpod
class ClassFuture extends _$ClassFuture {
  @override
  Future<int> build() async => 1;
}

@riverpod
class ClassFutureOr extends _$ClassFutureOr {
  @override
  FutureOr<m.Model?> build() => null;
}

@riverpod
class ClassStream extends _$ClassStream {
  @override
  Stream<List<int>> build() async* {}
}

@riverpod
class ClassRaw extends _$ClassRaw {
  @override
  Raw<Future<int>> build() async => 1;
}

@riverpod
class ClassVoid extends _$ClassVoid {
  @override
  void build() {}
}
