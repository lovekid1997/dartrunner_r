import 'package:json_annotation/json_annotation.dart';

part 'enums.g.dart';

enum Plain { one, two }

enum Values {
  @JsonValue('first-value')
  first,
  @JsonValue(2)
  second,
  @JsonValue(null)
  third,
  fourth,
  @JsonValue("it's \$5")
  fifth,
}

@JsonEnum(fieldRename: FieldRename.screamingSnake, alwaysCreate: true)
enum Loud { oneTwo, ThreeFour }

@JsonEnum(fieldRename: FieldRename.kebab)
enum Soft { oneTwo, three }

@JsonEnum(fieldRename: FieldRename.pascal, alwaysCreate: true)
enum Unused { oneTwo }

@JsonEnum(valueField: 'code', alwaysCreate: true)
enum Coded {
  a(1),
  b(2),
  @JsonValue(30)
  c(3);

  final int code;
  const Coded(this.code);
}

@JsonEnum(valueField: 'label')
enum Labeled {
  a(label: 'A'),
  b(label: null);

  final String? label;
  const Labeled({required this.label});
}

@JsonEnum(fieldRename: FieldRename.snake)
enum NotCreated { fooBar }

@JsonSerializable(includeIfNull: false)
class Enums {
  final Plain plain;
  final Plain? maybePlain;
  final Values values;
  final Loud loud;
  final Soft soft;
  final Coded? coded;
  final Labeled labeled;
  @JsonKey(unknownEnumValue: Plain.two)
  final Plain fallback;
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  final Plain? nothing;
  @JsonKey(defaultValue: Plain.two)
  final Plain preset;
  @JsonKey(defaultValue: Plain.one, unknownEnumValue: Plain.two)
  final Plain? both;
  @JsonKey(unknownEnumValue: Plain.one)
  final List<Plain> many;
  @JsonKey(unknownEnumValue: Values.fourth)
  final Set<Values> set;

  Enums(this.plain, this.maybePlain, this.values, this.loud, this.soft,
      this.coded, this.labeled, this.fallback, this.nothing, this.preset,
      this.both, this.many, this.set);

  factory Enums.fromJson(Map<String, dynamic> json) => _$EnumsFromJson(json);
  Map<String, dynamic> toJson() => _$EnumsToJson(this);
}
