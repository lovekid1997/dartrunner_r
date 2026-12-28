import 'package:json_annotation/json_annotation.dart';

part 'class_constants.g.dart';

const shadowed = JsonKey(name: 'of the library');

/// Annotations that are constants of the class itself.
@JsonSerializable()
class ClassConstants {
  ClassConstants(this.a, this.b, this.c, this.d);

  static const key = JsonKey(name: 'renamed', defaultValue: 3);
  static const shadowed = JsonKey(name: 'of the class');
  static const converter = Seconds();
  static const other = JsonKey(name: 'other');

  @key
  final int a;
  @shadowed
  final int b;
  @converter
  final Duration c;
  @ClassConstants.other
  final int? d;

  @JsonKey(includeToJson: true)
  int get e => 1;

  @getter
  int get f => 2;

  static const getter = JsonKey(includeToJson: true, name: 'got');
}

class Seconds implements JsonConverter<Duration, int> {
  const Seconds();
  @override
  Duration fromJson(int json) => Duration(seconds: json);
  @override
  int toJson(Duration object) => object.inSeconds;
}

@JsonEnum(alwaysCreate: true)
enum OwnValues {
  @first
  one,
  @JsonValue('2')
  two;

  static const first = JsonValue('1');
}

/// A constant of a super class is not in scope: this is the one of the library.
@JsonSerializable()
class Inherits extends Parent {
  Inherits(this.own);
  @shadowed
  final int own;
}

class Parent {
  static const shadowed = JsonKey(name: 'of the parent');
}
