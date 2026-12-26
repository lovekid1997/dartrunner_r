// Inputs for behavior that differs between releases of freezed.
import 'package:freezed_annotation/freezed_annotation.dart';

part 'releases.freezed.dart';

abstract class Tagged<T> {}

mixin Labelled<T> {}

typedef Any$ = dynamic;

/// The order of the constructors decides what early releases share.
@freezed
class Widening with _$Widening {
  const factory Widening.first(Object? a, int b, int c, int d, List<int> e) =
      WideningFirst;
  const factory Widening.second(
      int a, num b, int? c, double d, List<int>? e) = WideningSecond;
}

@freezed
class Narrowing with _$Narrowing {
  const factory Narrowing.first(int a, int? b, num c, {Leaf? d, required Leaf e}) =
      NarrowingFirst;
  const factory Narrowing.second(Object? a, int b, int c,
      {required Leaf d, Leaf? e}) = NarrowingSecond;
}

@freezed
class Returning with _$Returning {
  const factory Returning.first(int a, int? b) = ReturningFirst;
  const factory Returning.second(num a, int b) = ReturningSecond;
  const factory Returning.third(int a, int? b) = ReturningThird;
}

@freezed
class Leaf with _$Leaf {
  const factory Leaf(int id) = _Leaf;
}

@freezed
class Bound<T extends Object, U> with _$Bound<T, U> {
  const factory Bound(T? a, T b, U? c, List<T?>? d) = _Bound<T, U>;
}

@freezed
class Decorated with _$Decorated {
  @Implements<Tagged<int?>>()
  @With<Labelled<String?>>()
  const factory Decorated(int id) = _Decorated;
}

@freezed
class Do$llar<T> with _$Do$llar<T> {
  const factory Do$llar.one$x(int id) = _One<T>;
  const factory Do$llar.two(int id) = _Two<T>;
}

@freezed
class Unresolved with _$Unresolved {
  const factory Unresolved({
    required Item$<Missing> item,
    required List<Missing> list,
    required Map<String, dynamic> map,
    required Set<List<Missing>> deep,
    required Any$ any,
  }) = _Unresolved;
}

@freezed
class Item$<T> with _$Item$<T> {
  const factory Item$(T value) = _Item$<T>;
}

/// Not an expression body, but it ends with `;`.
@freezed
class Forwarded with _$Forwarded {
  const factory Forwarded(int id) = _Forwarded;

  factory Forwarded.fromJson(Map<String, dynamic> json) = _Forwarded.fromJson;
}
