import 'package:hive_ce/hive_ce.dart';
import 'package:json_annotation/json_annotation.dart';

part 'with_json.g.dart';

/// Both generators write to one file.
@JsonSerializable()
@HiveType(typeId: 50)
class User {
  User(this.name, {this.tags = const []});

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  @HiveField(0)
  final String name;

  @HiveField(1, defaultValue: <String>[])
  @JsonKey(name: 'all_tags')
  final List<String> tags;

  Map<String, dynamic> toJson() => _$UserToJson(this);
}
