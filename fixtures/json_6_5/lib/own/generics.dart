import 'package:json_annotation/json_annotation.dart';

part 'generics.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class Box<T, S extends num> {
  final T value;
  final T? maybe;
  final List<T> many;
  final Map<String, S?> map;
  final S count;

  Box(this.value, this.maybe, this.many, this.map, this.count);

  factory Box.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
    S Function(Object? json) fromJsonS,
  ) =>
      _$BoxFromJson(json, fromJsonT, fromJsonS);

  Map<String, dynamic> toJson(
    Object? Function(T value) toJsonT,
    Object? Function(S value) toJsonS,
  ) =>
      _$BoxToJson(this, toJsonT, toJsonS);
}

@JsonSerializable()
class Holder {
  final Box<int, double> ints;
  final Box<DateTime?, int>? dates;
  final List<Box<Holder, num>> nested;

  Holder(this.ints, this.dates, this.nested);

  factory Holder.fromJson(Map<String, dynamic> json) => _$HolderFromJson(json);
  Map<String, dynamic> toJson() => _$HolderToJson(this);
}

@JsonSerializable(genericArgumentFactories: true, explicitToJson: true)
class Wrapper<T> {
  final Box<T, int> box;
  final Box<List<T>, int>? lists;

  Wrapper(this.box, this.lists);

  factory Wrapper.fromJson(
          Map<String, dynamic> json, T Function(Object? json) fromJsonT) =>
      _$WrapperFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$WrapperToJson(this, toJsonT);
}

class Wrapped {
  final int value;
  Wrapped(this.value);
  factory Wrapped.fromJson(int json) => Wrapped(json);
  int toJson() => value;
}

class FromMap {
  FromMap.fromJson(Map<String, Object?> json);
  Map<String, Object?> toJson() => {};
}

class FromNullable {
  FromNullable.fromJson([String? json]);
  String? toJson() => null;
}

class FromList {
  FromList.fromJson(List<dynamic> json);
  List<dynamic> toJson() => [];
}

class FromGeneric<T> {
  FromGeneric.fromJson(List<T> json);
  List<T> toJson() => [];
}

@JsonSerializable()
class Custom {
  final Wrapped wrapped;
  final Wrapped? maybe;
  final List<Wrapped> many;
  final FromMap map;
  final FromMap? maybeMap;
  final FromNullable nullable;
  final FromList list;
  final FromGeneric<int> generic;
  final Map<String, Wrapped> byName;

  Custom(this.wrapped, this.maybe, this.many, this.map, this.maybeMap,
      this.nullable, this.list, this.generic, this.byName);

  factory Custom.fromJson(Map<String, dynamic> json) => _$CustomFromJson(json);
  Map<String, dynamic> toJson() => _$CustomToJson(this);
}

@JsonSerializable(explicitToJson: true)
class Explicit {
  final Wrapped wrapped;
  final Wrapped? maybe;
  final FromNullable nullable;
  final Explicit? self;
  final List<Explicit>? children;

  Explicit(this.wrapped, this.maybe, this.nullable, this.self, this.children);

  factory Explicit.fromJson(Map<String, dynamic> json) =>
      _$ExplicitFromJson(json);
  Map<String, dynamic> toJson() => _$ExplicitToJson(this);
}
