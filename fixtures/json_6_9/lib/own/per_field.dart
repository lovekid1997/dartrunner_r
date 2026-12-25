import 'package:json_annotation/json_annotation.dart';

part 'per_field.g.dart';

enum Size { small, large }

@JsonSerializable(createPerFieldToJson: true, includeIfNull: false)
class PerField {
  final int a;
  final String? b;
  final Size? size;
  @JsonKey(includeToJson: false)
  final int skipped;
  final List<DateTime?> dates;

  PerField(this.a, this.b, this.size, this.skipped, this.dates);

  factory PerField.fromJson(Map<String, dynamic> json) =>
      _$PerFieldFromJson(json);
}

@JsonSerializable(createPerFieldToJson: true, genericArgumentFactories: true)
class GenericPerField<T extends Object> {
  final T value;
  final T? maybe;
  GenericPerField(this.value, this.maybe);

  factory GenericPerField.fromJson(
          Map<String, dynamic> json, T Function(Object? json) fromJsonT) =>
      _$GenericPerFieldFromJson(json, fromJsonT);
  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$GenericPerFieldToJson(this, toJsonT);
}

@JsonSerializable()
class Included {
  @JsonKey(includeFromJson: true, includeToJson: true)
  int? _secret;

  @JsonKey(includeFromJson: true)
  int? _readOnly;

  @JsonKey(includeToJson: true)
  int get computed => 1;

  @JsonKey(includeFromJson: false)
  int? written;

  @JsonKey(includeToJson: false)
  int? read;

  @JsonKey(includeFromJson: false, includeToJson: false)
  int? neither;

  @JsonKey(includeFromJson: false, includeToJson: true)
  final int fixed = 2;

  Included();

  factory Included.fromJson(Map<String, dynamic> json) =>
      _$IncludedFromJson(json);
  Map<String, dynamic> toJson() => _$IncludedToJson(this);
}

@JsonEnum(valueField: 'index', alwaysCreate: true)
enum Indexed { x, y }
