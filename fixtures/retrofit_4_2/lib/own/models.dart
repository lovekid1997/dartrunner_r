import 'package:freezed_annotation/freezed_annotation.dart';

part 'models.freezed.dart';
part 'models.g.dart';

/// `toJson` is only in the generated part, which retrofit does not see.
@freezed
class FrozenItem with _$FrozenItem {
  const factory FrozenItem({required String id, int? count}) = _FrozenItem;

  factory FrozenItem.fromJson(Map<String, dynamic> json) =>
      _$FrozenItemFromJson(json);
}

class Item {
  Item();
  factory Item.fromJson(Map<String, dynamic> json) => Item();
  Map<String, dynamic> toJson() => {};
}

/// `toJson` is inherited.
class SpecialItem extends Item {}

@JsonSerializable(genericArgumentFactories: true)
class Envelope<T> {
  Envelope();
  factory Envelope.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      Envelope();
  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) => {};
}

@JsonSerializable(genericArgumentFactories: true)
class Pair<A, B> {
  Pair();
  factory Pair.fromJson(
    Map<String, dynamic> json,
    A Function(Object? json) fromJsonA,
    B Function(Object? json) fromJsonB,
  ) =>
      Pair();
  Map<String, dynamic> toJson(
    Object? Function(A value) toJsonA,
    Object? Function(B value) toJsonB,
  ) =>
      {};
}

class Box<T> {
  Box();
  factory Box.fromJson(Map<String, dynamic> json) => Box();
  Map<String, dynamic> toJson() => {};
}

enum Color { red, green }

typedef Json = Map<String, dynamic>;

enum Size {
  small;

  Map<String, dynamic> toJson() => {};
}

mixin Jsonable {
  Map<String, dynamic> toJson();
}
