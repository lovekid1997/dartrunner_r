import 'package:json_annotation/json_annotation.dart';

part 'maps.g.dart';

@JsonSerializable()
class Maps {
  Maps();

  Map<Object, dynamic> objects = {};
  Map<dynamic, int> dynamics = {};
  Map<Object, List<int>>? lists;
  Map<String, double> doubles = {};
  Map<DateTime, int> dates = {};
}

@JsonSerializable(anyMap: true)
class AnyMaps {
  AnyMaps();

  Map<Object, int> objects = {};
  Map<dynamic, int> dynamics = {};
  Map<String, List<int>?> lists = {};
}

@JsonSerializable(dateTimeUtc: true)
class UtcKeys {
  UtcKeys();

  Map<DateTime, int> dates = {};
  Map<DateTime, DateTime>? both;
}
