import 'package:json_annotation/json_annotation.dart';

part 'json_keys.g.dart';

@JsonSerializable(createJsonKeys: true, fieldRename: FieldRename.snake)
class Keyed {
  final int someValue;
  @JsonKey(name: r'$other')
  final int? other;
  Keyed(this.someValue, this.other);

  factory Keyed.fromJson(Map<String, dynamic> json) => _$KeyedFromJson(json);
  Map<String, dynamic> toJson() => _$KeyedToJson(this);
}
