import 'package:json_annotation/json_annotation.dart';

part 'annotation_rules.g.dart';
part 'annotation_rules_part.dart';

/// A subclass of `JsonValue` is not read.
class Code extends JsonValue {
  const Code(super.value);
}

enum Marked {
  @Code('x')
  subclass,
  @JsonValue('y')
  exact,
}

/// A getter has no value.
@JsonEnum(valueField: 'code')
enum WithGetter {
  first,
  second;

  int get code => 1;
}

/// Optional parameters of a helper do not count.
class Box<T> {
  Box(this.value);
  final T? value;
  factory Box.fromJson(Map<String, dynamic> json, T Function(Object? json, [int? x]) fromJsonT) =>
      Box(null);
  Map<String, dynamic> toJson(Object? Function(T value, {int? x}) toJsonT) => {};
}

/// Function types with parameters in annotations.
class Marker<T> {
  const Marker({String? name});
}

@Marker<void Function(int)>(name: 'x')
class NotGenerated {}

@Marker<int Function(int)>()
@JsonSerializable()
class Rules {
  Rules(this.marked, this.getter, this.box);
  final Marked marked;
  final WithGetter getter;
  final Box<int> box;
}

@JsonLiteral('literal_places.json')
const int second = 1;

@JsonLiteral('literal_places.json')
void third() {}

@JsonLiteral('literal_places.json')
class First {}

/// `new` is the constructor without a name.
@JsonSerializable(constructor: 'new')
class NamedNew {
  NamedNew(this.a);
  final int a;
}
