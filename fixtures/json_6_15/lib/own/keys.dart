import 'package:json_annotation/json_annotation.dart';

part 'keys.g.dart';

/// Fields that only `toJson` uses are allowed keys.
@JsonSerializable(disallowUnrecognizedKeys: true)
class Allowed {
  Allowed(this.a);

  @JsonKey(required: true)
  final int a;

  @JsonKey(includeToJson: true)
  int get doubled => a * 2;

  @JsonKey(includeToJson: true)
  final int _secret = 1;
}

/// Without a factory the fields come back too.
@JsonSerializable(createFactory: false)
class NoFactory {
  NoFactory(this.a);

  final int a;

  @JsonKey(includeToJson: true)
  final int _secret = 2;
}
