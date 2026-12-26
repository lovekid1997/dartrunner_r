import 'package:json_annotation/json_annotation.dart';

part 'enums.g.dart';

@JsonEnum(valueField: 'name')
enum Named { first, second }

enum WithNull {
  @JsonValue(null)
  nothing,
  @JsonValue('s')
  something,
}

enum Numbers {
  @JsonValue(1)
  one,
  @JsonValue(2)
  two,
}

enum Mixed {
  @JsonValue(1)
  one,
  @JsonValue('two')
  two,
}

enum NumberOrNull {
  @JsonValue(1)
  one,
  @JsonValue(null)
  none,
}

@JsonSerializable()
class Enums {
  Enums(this.named, this.withNull, {this.fallback = WithNull.something});

  final Named named;
  final WithNull withNull;
  final WithNull fallback;
  WithNull? optional;

  @JsonKey(defaultValue: WithNull.something)
  WithNull? nullableFallback;

  Map<Numbers, int> numbers = {};
  Map<Mixed, int>? mixed;
  Map<NumberOrNull, int> orNull = {};
  Map<WithNull, int> strings = {};

  @JsonKey(unknownEnumValue: Numbers.one)
  Map<String, Numbers> values = {};

  @JsonKey(unknownEnumValue: Numbers.two)
  List<Map<String, Numbers>> deep = [];

  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  Map<Numbers, Numbers?> both = {};
}

@JsonSerializable(anyMap: true)
class AnyEnumKeys {
  AnyEnumKeys();

  Map<Numbers, int> numbers = {};
  Map<Mixed, int> mixed = {};
}
