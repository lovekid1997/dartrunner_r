import 'package:json_annotation/json_annotation.dart';

part 'param_keys.g.dart';

Object? _read(Map<dynamic, dynamic> json, String key) => json[key];

enum Kind { a, b }

/// `@JsonKey` at the parameters of the constructor.
@JsonSerializable(checked: true)
class Params {
  Params(
    @JsonKey(name: 'first') this.a, {
    @JsonKey(defaultValue: 5) int? b,
    @JsonKey(name: 'c-c', includeIfNull: false) this.c,
    @JsonKey(readValue: _read, unknownEnumValue: Kind.b) this.kind = Kind.a,
    @JsonKey(required: true, disallowNullValue: true) this.d,
    @JsonKey(includeToJson: false) this.e = 'x',
    @JsonKey(name: 'from param') this.both = 1,
  }) : b = b ?? 0;

  final int a;
  final int b;
  final String? c;
  final Kind kind;
  final String? d;
  final String e;
  @JsonKey(name: 'from field', defaultValue: 7)
  final int both;
}

class Parent {
  Parent({this.inherited = 1});
  final int inherited;
}

@JsonSerializable()
class Child extends Parent {
  Child({@JsonKey(name: 'up') super.inherited, @JsonKey(includeFromJson: false) this.off});
  final int? off;
}

@JsonSerializable(constructor: 'other')
class Other {
  Other(@JsonKey(name: 'no') this.x);
  Other.other(@JsonKey(name: 'yes') this.x);
  final int x;
}
