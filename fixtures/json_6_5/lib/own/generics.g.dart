// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'generics.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Box<T, S> _$BoxFromJson<T, S extends num>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
  S Function(Object? json) fromJsonS,
) =>
    Box<T, S>(
      fromJsonT(json['value']),
      _$nullableGenericFromJson(json['maybe'], fromJsonT),
      (json['many'] as List<dynamic>).map(fromJsonT).toList(),
      (json['map'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, _$nullableGenericFromJson(e, fromJsonS)),
      ),
      fromJsonS(json['count']),
    );

Map<String, dynamic> _$BoxToJson<T, S extends num>(
  Box<T, S> instance,
  Object? Function(T value) toJsonT,
  Object? Function(S value) toJsonS,
) =>
    <String, dynamic>{
      'value': toJsonT(instance.value),
      'maybe': _$nullableGenericToJson(instance.maybe, toJsonT),
      'many': instance.many.map(toJsonT).toList(),
      'map': instance.map
          .map((k, e) => MapEntry(k, _$nullableGenericToJson(e, toJsonS))),
      'count': toJsonS(instance.count),
    };

T? _$nullableGenericFromJson<T>(
  Object? input,
  T Function(Object? json) fromJson,
) =>
    input == null ? null : fromJson(input);

Object? _$nullableGenericToJson<T>(
  T? input,
  Object? Function(T value) toJson,
) =>
    input == null ? null : toJson(input);

Holder _$HolderFromJson(Map<String, dynamic> json) => Holder(
      Box<int, double>.fromJson(json['ints'] as Map<String, dynamic>,
          (value) => value as int, (value) => (value as num).toDouble()),
      json['dates'] == null
          ? null
          : Box<DateTime?, int>.fromJson(
              json['dates'] as Map<String, dynamic>,
              (value) => value == null ? null : DateTime.parse(value as String),
              (value) => value as int),
      (json['nested'] as List<dynamic>)
          .map((e) => Box<Holder, num>.fromJson(
              e as Map<String, dynamic>,
              (value) => Holder.fromJson(value as Map<String, dynamic>),
              (value) => value as num))
          .toList(),
    );

Map<String, dynamic> _$HolderToJson(Holder instance) => <String, dynamic>{
      'ints': instance.ints.toJson(
        (value) => value,
        (value) => value,
      ),
      'dates': instance.dates?.toJson(
        (value) => value?.toIso8601String(),
        (value) => value,
      ),
      'nested': instance.nested
          .map((e) => e.toJson(
                (value) => value,
                (value) => value,
              ))
          .toList(),
    };

Wrapper<T> _$WrapperFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    Wrapper<T>(
      Box<T, int>.fromJson(json['box'] as Map<String, dynamic>,
          (value) => fromJsonT(value), (value) => value as int),
      json['lists'] == null
          ? null
          : Box<List<T>, int>.fromJson(
              json['lists'] as Map<String, dynamic>,
              (value) => (value as List<dynamic>).map(fromJsonT).toList(),
              (value) => value as int),
    );

Map<String, dynamic> _$WrapperToJson<T>(
  Wrapper<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'box': instance.box.toJson(
        (value) => toJsonT(value),
        (value) => value,
      ),
      'lists': instance.lists?.toJson(
        (value) => value.map(toJsonT).toList(),
        (value) => value,
      ),
    };

Custom _$CustomFromJson(Map<String, dynamic> json) => Custom(
      Wrapped.fromJson(json['wrapped'] as int),
      json['maybe'] == null ? null : Wrapped.fromJson(json['maybe'] as int),
      (json['many'] as List<dynamic>)
          .map((e) => Wrapped.fromJson(e as int))
          .toList(),
      FromMap.fromJson(json['map'] as Map<String, dynamic>),
      json['maybeMap'] == null
          ? null
          : FromMap.fromJson(json['maybeMap'] as Map<String, dynamic>),
      FromNullable.fromJson(json['nullable'] as String),
      FromList.fromJson(json['list'] as List<dynamic>),
      FromGeneric<int>.fromJson(
          (json['generic'] as List<dynamic>).map((e) => e as int).toList()),
      (json['byName'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, Wrapped.fromJson(e as int)),
      ),
    );

Map<String, dynamic> _$CustomToJson(Custom instance) => <String, dynamic>{
      'wrapped': instance.wrapped,
      'maybe': instance.maybe,
      'many': instance.many,
      'map': instance.map,
      'maybeMap': instance.maybeMap,
      'nullable': instance.nullable,
      'list': instance.list,
      'generic': instance.generic,
      'byName': instance.byName,
    };

Explicit _$ExplicitFromJson(Map<String, dynamic> json) => Explicit(
      Wrapped.fromJson(json['wrapped'] as int),
      json['maybe'] == null ? null : Wrapped.fromJson(json['maybe'] as int),
      FromNullable.fromJson(json['nullable'] as String),
      json['self'] == null
          ? null
          : Explicit.fromJson(json['self'] as Map<String, dynamic>),
      (json['children'] as List<dynamic>?)
          ?.map((e) => Explicit.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ExplicitToJson(Explicit instance) => <String, dynamic>{
      'wrapped': instance.wrapped.toJson(),
      'maybe': instance.maybe?.toJson(),
      'nullable': instance.nullable.toJson(),
      'self': instance.self?.toJson(),
      'children': instance.children?.map((e) => e.toJson()).toList(),
    };
