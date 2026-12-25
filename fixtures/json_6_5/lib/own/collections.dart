import 'dart:collection';

import 'package:json_annotation/json_annotation.dart';

part 'collections.g.dart';

enum Color { red, green, deepBlue }

@JsonSerializable()
class Item {
  final int id;
  Item(this.id);
  factory Item.fromJson(Map<String, dynamic> json) => _$ItemFromJson(json);
  Map<String, dynamic> toJson() => _$ItemToJson(this);
}

@JsonSerializable()
class Lists {
  final List<int> ints;
  final List<int?>? maybeInts;
  final List<String> strings;
  final List<double> doubles;
  final List<dynamic> dynamics;
  final List<Object> objects;
  final List<Object?> nullables;
  final List rawList;
  final Set<String> names;
  final Set<int>? maybeSet;
  final Iterable<int> iterable;
  final Iterable<DateTime?> dates;
  final Set<Duration> durations;
  final List<Item> items;
  final List<Item?>? maybeItems;
  final List<List<Color>> colors;
  final List<BigInt>? bigs;
  final List<Uri> uris;

  Lists(
      this.ints,
      this.maybeInts,
      this.strings,
      this.doubles,
      this.dynamics,
      this.objects,
      this.nullables,
      this.rawList,
      this.names,
      this.maybeSet,
      this.iterable,
      this.dates,
      this.durations,
      this.items,
      this.maybeItems,
      this.colors,
      {this.bigs,
      this.uris = const []});

  factory Lists.fromJson(Map<String, dynamic> json) => _$ListsFromJson(json);
  Map<String, dynamic> toJson() => _$ListsToJson(this);
}

class MyList extends ListBase<int> {
  final List<int> _inner = [];
  @override
  int get length => _inner.length;
  @override
  set length(int value) => _inner.length = value;
  @override
  int operator [](int index) => _inner[index];
  @override
  void operator []=(int index, int value) => _inner[index] = value;
}

@JsonSerializable(createFactory: false)
class OnlyToJson {
  final MyList? list;
  final MyMap? map;
  final List<MyList> lists;
  final Queue<int>? queue;
  OnlyToJson(this.list, this.map, this.lists, this.queue);
  Map<String, dynamic> toJson() => _$OnlyToJsonToJson(this);
}

abstract class MyMap implements Map<DateTime, Color> {}

@JsonSerializable()
class Maps {
  final Map plain;
  final Map<dynamic, dynamic> dynamicKeys;
  final Map<String, dynamic> object;
  final Map<String, Object?>? maybeObject;
  final Map<Object, Object> objects;
  final Map<String, int> counts;
  final Map<String, int>? maybeCounts;
  final Map<String, double> ratios;
  final Map<String, String?> words;
  final Map<String, Item> items;
  final Map<Color, int> byColor;
  final Map<int, String?>? byInt;
  final Map<DateTime, DateTime> byDate;
  final Map<BigInt, Uri?> byBig;
  final Map<Uri, Duration> byUri;
  final Map<String, List<Map<String, Item?>>>? nested;

  Maps(
      this.plain,
      this.dynamicKeys,
      this.object,
      this.maybeObject,
      this.objects,
      this.counts,
      this.maybeCounts,
      this.ratios,
      this.words,
      this.items,
      this.byColor,
      this.byInt,
      this.byDate,
      this.byBig,
      this.byUri,
      this.nested);

  factory Maps.fromJson(Map<String, dynamic> json) => _$MapsFromJson(json);
  Map<String, dynamic> toJson() => _$MapsToJson(this);
}

@JsonSerializable(anyMap: true, explicitToJson: true)
class AnyMaps {
  final Map plain;
  final Map<dynamic, dynamic>? dynamicKeys;
  final Map<String, dynamic> object;
  final Map<Object, dynamic> objectKeys;
  final Map<Object, int> objectCounts;
  final Map<String, int> counts;
  final Map<String, Item> items;
  final Map<int, Item?> byInt;
  final Map<Color, Color?> byColor;
  final Item? item;
  final List<Item> list;

  AnyMaps(this.plain, this.dynamicKeys, this.object, this.objectKeys,
      this.objectCounts, this.counts, this.items, this.byInt, this.byColor,
      this.item, this.list);

  factory AnyMaps.fromJson(Map json) => _$AnyMapsFromJson(json);
  Map<String, dynamic> toJson() => _$AnyMapsToJson(this);
}
