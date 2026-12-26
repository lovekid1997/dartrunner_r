import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'unions.freezed.dart';
part 'unions.g.dart';

@freezed
sealed class Shape with _$Shape {
  const factory Shape.circle(double radius, {Color? color}) = Circle;
  const factory Shape.square(int radius, [int? width]) = _Square;
  const factory Shape() = NoShape;
  factory Shape.fromJson(Map<String, dynamic> json) => _$ShapeFromJson(json);
}

enum Color { red }

@freezed
abstract class NotSealed with _$NotSealed {
  /// About a.
  const factory NotSealed.a({
    /// The value.
    required int value,
    @JsonKey(name: 'x') String? other,
  }) = NotSealedA;
  const factory NotSealed.b({required num value, @Default('b') String other}) = NotSealedB;
}

@Freezed(map: FreezedMapOptions.none, when: FreezedWhenOptions(when: true, maybeWhen: false))
sealed class SomePatterns with _$SomePatterns {
  const factory SomePatterns.a(int x) = SomeA;
  const factory SomePatterns.b() = SomeB;
}

@Freezed(map: FreezedMapOptions.none, when: FreezedWhenOptions.none)
sealed class NoPatterns with _$NoPatterns {
  const factory NoPatterns.a(int x) = NoA;
}

@Freezed(unionKey: 'kind', unionValueCase: FreezedUnionCase.snake, fallbackUnion: 'other')
sealed class Event<T> with _$Event<T> {
  const factory Event.didStart(T data) = DidStart<T>;
  @FreezedUnionValue('stop')
  const factory Event.didStop({required String kind}) = DidStop<T>;
  const factory Event.other() = Other<T>;
}

@Freezed(toStringOverride: false, equal: false, copyWith: false)
abstract class Bare with _$Bare {
  const factory Bare({required int a, List<int>? b}) = _Bare;
}

@Freezed(makeCollectionsUnmodifiable: false)
abstract class Raw with _$Raw {
  @Assert('a.isNotEmpty', 'empty')
  @Assert('b != null')
  factory Raw(List<int> a, {Set<String>? b, Map<String, Object?>? c, Iterable<int>? d}) = _Raw;
}

@freezed
abstract class Collections with _$Collections {
  const factory Collections(List<int> a, {Set<String>? b, @Default({}) Map<String, Object?> c}) =
      _Collections;
}

mixin Named {}
mixin Aged<T> {}

@freezed
sealed class Decorated with _$Decorated {
  @With<Named>()
  @With<Aged<int>>()
  @Implements<Comparable<Object>>()
  const factory Decorated.a() = DecoratedA;
  @With<Named>()
  @With<Named>()
  const factory Decorated.b(int $a) = DecoratedB;
}

@unfreezed
abstract class Open with _$Open {
  factory Open({required int a, required final int b}) = _Open;
}

@freezed
abstract class Many with _$Many {
  const factory Many({
    int? a1, int? a2, int? a3, int? a4, int? a5, int? a6, int? a7, int? a8, int? a9, int? a10,
    int? a11, int? a12, int? a13, int? a14, int? a15, int? a16, int? a17, int? a18, int? a19, int? a20,
    dynamic other,
  }) = _Many;
}
