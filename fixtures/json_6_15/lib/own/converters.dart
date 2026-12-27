import 'package:json_annotation/json_annotation.dart';

part 'converters.g.dart';

class Meters {
  const Meters(this.value);
  final double value;
}

class MetersConverter implements JsonConverter<Meters, double> {
  const MetersConverter();

  @override
  Meters fromJson(double json) => Meters(json);

  @override
  double toJson(Meters object) => object.value;
}

class Id {
  const Id(this.value);
  final String value;
}

class IdConverter implements JsonConverter<Id, String> {
  const IdConverter();

  @override
  Id fromJson(String json) => Id(json);

  @override
  String toJson(Id object) => object.value;
}

class DayConverter implements JsonConverter<DateTime, String> {
  const DayConverter();

  @override
  DateTime fromJson(String json) => DateTime.parse(json);

  @override
  String toJson(DateTime object) => object.toIso8601String();
}

class Boxed<T> implements JsonConverter<T, Object?> {
  const Boxed();

  @override
  T fromJson(Object? json) => json as T;

  @override
  Object? toJson(T object) => object;
}

class ListBoxed<T> implements JsonConverter<List<T>, Object> {
  const ListBoxed();

  @override
  List<T> fromJson(Object json) => [];

  @override
  Object toJson(List<T> object) => object;
}

class Strict<T extends Object> implements JsonConverter<T, Object> {
  const Strict();

  @override
  T fromJson(Object json) => json as T;

  @override
  Object toJson(T object) => object;
}

class NumberText implements JsonConverter<int, String> {
  const NumberText();

  @override
  int fromJson(String json) => int.parse(json);

  @override
  String toJson(int object) => '$object';
}

class MaybeNumberText implements JsonConverter<int?, String?> {
  const MaybeNumberText();

  @override
  int? fromJson(String? json) => null;

  @override
  String? toJson(int? object) => null;
}

@JsonSerializable(includeIfNull: false)
@MetersConverter()
@IdConverter()
@DayConverter()
class Converted {
  Converted(this.distance, this.id);

  Meters? distance;
  Id? id;
  Map<DateTime, Id> byDay = {};
  Map<DateTime, Meters>? meters;

  @NumberText()
  @MaybeNumberText()
  int number = 0;

  @NumberText()
  @MaybeNumberText()
  int? maybe;
}

@JsonSerializable(anyMap: true)
@DayConverter()
class AnyDays {
  AnyDays();

  Map<DateTime, int> byDay = {};

  @NumberText()
  Map<int, int> numbers = {};
}

@JsonSerializable()
class Explicit {
  Explicit(this.value);

  @Boxed<int>()
  int value;

  @ListBoxed<String>()
  List<String>? names;
}

@JsonSerializable(genericArgumentFactories: false)
class Generic<T, U extends Object> {
  Generic(this.value, this.items, this.maybe, this.strict);

  @Boxed()
  T value;

  @ListBoxed()
  List<T> items;

  @Boxed()
  T? maybe;

  @Strict()
  U? strict;

  factory Generic.fromJson(Map<String, dynamic> json) => _$GenericFromJson<T, U>(json);
}
