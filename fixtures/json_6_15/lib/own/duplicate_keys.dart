import 'package:json_annotation/json_annotation.dart';

part 'duplicate_keys.g.dart';

/// Since 6.15.2 a key that only `fromJson` has twice is listed once.
@JsonSerializable(disallowUnrecognizedKeys: true)
class Twice {
  Twice(this.a, this.b);

  @JsonKey(required: true)
  final int a;

  @JsonKey(name: 'a', required: true, includeToJson: false)
  final int b;
}
