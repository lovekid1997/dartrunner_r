import 'package:json_annotation/json_annotation.dart';

part 'convert.g.dart';

T same<T>(T value) => value;

String anything<T extends Object>(T value) => '$value';

int? parse(String value) => int.tryParse(value);

int plain(int? value) => value ?? 0;

String write(int value) => '$value';

int read(String value) => int.parse(value);

@JsonSerializable()
class Converted {
  Converted({this.fromParameter = 1, @JsonKey(fromJson: read, toJson: write) this.a = 0});

  @JsonKey(fromJson: same, toJson: same)
  int fromParameter;

  int a;

  @JsonKey(fromJson: same, toJson: same)
  List<int> generic = [];

  @JsonKey(toJson: anything)
  int other = 0;

  @JsonKey(fromJson: parse, defaultValue: 3)
  int parsed = 0;

  @JsonKey(fromJson: parse, defaultValue: 4)
  int? parsedOrNull;

  @JsonKey(fromJson: read)
  int? nullable;

  @JsonKey(fromJson: plain)
  int? accepted;

  @JsonKey(includeIfNull: false, toJson: same)
  int? hidden;
}
