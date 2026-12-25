import 'package:json_annotation/json_annotation.dart';

part 'records.g.dart';

typedef Pair = (int, String?);

enum Side { left, right }

@JsonSerializable()
class Item {
  final int id;
  Item(this.id);
  factory Item.fromJson(Map<String, dynamic> json) => _$ItemFromJson(json);
  Map<String, dynamic> toJson() => _$ItemToJson(this);
}

@JsonSerializable()
class Records {
  final () empty;
  final (int,) one;
  final (int, double?) two;
  final Pair pair;
  final ({int b, String a}) named;
  final (DateTime, {Side side, Item? item})? mixed;
  final List<(int, int)> list;
  final Map<String, (Duration, Uri?)?> map;
  final ((int, int), {List<(String,)?> inner}) nested;

  Records(this.empty, this.one, this.two, this.pair, this.named, this.mixed,
      this.list, this.map, this.nested);

  factory Records.fromJson(Map<String, dynamic> json) =>
      _$RecordsFromJson(json);
  Map<String, dynamic> toJson() => _$RecordsToJson(this);
}

@JsonSerializable(anyMap: true, includeIfNull: false)
class AnyRecords {
  final (int, String) pair;
  final ({bool flag})? maybe;
  @JsonKey(defaultValue: null)
  final (num,)? other;

  AnyRecords(this.pair, this.maybe, this.other);

  factory AnyRecords.fromJson(Map json) => _$AnyRecordsFromJson(json);
  Map<String, dynamic> toJson() => _$AnyRecordsToJson(this);
}
