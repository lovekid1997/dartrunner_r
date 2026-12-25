import 'package:json_annotation/json_annotation.dart';

part 'defaults.g.dart';

enum Mode { fastMode, slowMode }

@JsonSerializable()
class Defaults {
  final int oneTwo;
  final Mode? mode;
  final Child? child;

  Defaults.make(this.oneTwo, this.mode, this.child);

  factory Defaults.fromJson(Map json) => _$DefaultsFromJson(json);
  Map<String, dynamic> toJson() => _$DefaultsToJson(this);
}

@JsonSerializable()
class Child {
  final int id;
  Child.make(this.id);
  factory Child.fromJson(Map json) => _$ChildFromJson(json);
  Map<String, dynamic> toJson() => _$ChildToJson(this);
}

@JsonSerializable()
class Generic<T> {
  final T value;
  Generic.make(this.value);
  factory Generic.fromJson(Map json, T Function(Object? json) fromJsonT) =>
      _$GenericFromJson(json, fromJsonT);
  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$GenericToJson(this, toJsonT);
}

@JsonSerializable(
  anyMap: false,
  checked: false,
  constructor: '',
  createFieldMap: false,
  disallowUnrecognizedKeys: false,
  explicitToJson: false,
  fieldRename: FieldRename.none,
  includeIfNull: true,
)
class Overridden {
  final int oneTwo;
  final Child? child;
  Overridden(this.oneTwo, this.child);
  factory Overridden.fromJson(Map<String, dynamic> json) =>
      _$OverriddenFromJson(json);
  Map<String, dynamic> toJson() => _$OverriddenToJson(this);
}
