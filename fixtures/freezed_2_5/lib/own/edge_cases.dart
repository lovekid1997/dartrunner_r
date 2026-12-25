// @dart=3.2
import 'dart:async' as async;
import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';

import 'sample_bloc.dart';
import 'shapes.dart' as a;
import 'types.dart';

part 'edge_cases.freezed.dart';

// `Object.hash` takes at most 20 values, `runtimeType` included.
@freezed
class Hash19 with _$Hash19 {
  const factory Hash19({
    int? f0,
    int? f1,
    int? f2,
    int? f3,
    int? f4,
    int? f5,
    int? f6,
    int? f7,
    int? f8,
    int? f9,
    int? f10,
    int? f11,
    int? f12,
    int? f13,
    int? f14,
    int? f15,
    int? f16,
    int? f17,
  }) = _Hash19;
}

@freezed
class Hash20 with _$Hash20 {
  const factory Hash20({
    int? f0,
    int? f1,
    int? f2,
    int? f3,
    int? f4,
    int? f5,
    int? f6,
    int? f7,
    int? f8,
    int? f9,
    int? f10,
    int? f11,
    int? f12,
    int? f13,
    int? f14,
    int? f15,
    int? f16,
    int? f17,
    int? f18,
  }) = _Hash20;
}

@freezed
class Hash21 with _$Hash21 {
  const factory Hash21({
    int? f0,
    int? f1,
    int? f2,
    int? f3,
    int? f4,
    int? f5,
    int? f6,
    int? f7,
    int? f8,
    int? f9,
    int? f10,
    int? f11,
    int? f12,
    int? f13,
    int? f14,
    int? f15,
    int? f16,
    int? f17,
    int? f18,
    int? f19,
  }) = _Hash21;
}

@freezed
class Mixed with _$Mixed {
  const factory Mixed({
    required Inner inner,
    required Leaf? leaf,
    required SampleState state,
    required async.Future<int> future,
    required a.Shape first,
    required a.Box<a.Shape> box,
    required Uint8List bytes,
    required List<Callback> callbacks,
    required Map<String, void Function(int a, {required String b})> handlers,
    required Transform<int, List<String>> transform,
    required List<(int, String)> pairs,
    required ({int x, int y}) point,
    required FutureOr2 later,
    required Never? never,
    required num value,
    required String $dollar,
    @Deprecated('use value') int? old,
    // An ordinary comment.
    /* block */ int? commented,
    @Default(<String, List<int>>{'a': [1]}) Map<String, List<int>> nested,
    @Default(const Duration(days: 1)) Duration day,
    @Default(-1) int negative,
    @Default("it's \$5") String quoted,
  }) = _Mixed;
}

typedef FutureOr2 = async.FutureOr<int>;

@freezed
class Union with _$Union {
  const factory Union(int id, {Leaf? leaf, List<int>? list, Object? extra}) =
      UnionDefault;
  const factory Union.leafy(int? id,
      {required Leaf leaf, required List<int> list, String? extra}) = UnionLeafy;
  const factory Union.other(int id,
      {required Leaf leaf,
      required Iterable<int> list,
      dynamic extra}) = _UnionOther;
}

@freezed
class Functions with _$Functions {
  const factory Functions.a(void Function(int) f, (int, String) r, int same) =
      FunctionsA;
  const factory Functions.b(void Function(num) f, (num, String) r, int same) =
      FunctionsB;
}

@freezed
class Recursive with _$Recursive {
  const factory Recursive.node(
      {required Recursive left, required List<Recursive> children}) = Node;
  const factory Recursive.leaf({required Recursive? left}) = End;
}

@freezed
class Unknown with _$Unknown {
  const factory Unknown({
    required Missing missing,
    Missing? maybe,
    required List<Missing> list,
    required Map<String, List<Missing>> deep,
    untyped,
  }) = _Unknown;
}

@freezed
sealed class Bounded<T extends Animal, S> with _$Bounded<T, S> {
  const factory Bounded.one(T a, S b, S? c) = BoundedOne<T, S>;
  const factory Bounded.two(T a, List<S> b) = BoundedTwo<T, S>;
}

abstract class Base {
  int get id;
  bool operator ==(Object other);
}

@freezed
class WithBase with _$WithBase implements Base {
  const WithBase._();
  @Implements<Animal>()
  @With<Extra>()
  const factory WithBase({required int id}) = _WithBase;
  static int count = 0;
  int twice() => id * 2;
}

mixin Extra {}

@freezed
class Empty with _$Empty {
  const factory Empty() = _Empty;
}
