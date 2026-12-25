// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'generic_parents.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Same<T> _$SameFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    Same<T>(
      json['x'] as String,
      fromJsonT(json['y']),
    );

Map<String, dynamic> _$SameToJson<T>(
  Same<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'x': instance.x,
      'y': toJsonT(instance.y),
    };

Passed<T> _$PassedFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    Passed<T>(
      fromJsonT(json['x']),
    )
      ..m = json['m'] as int?
      ..byName = (json['byName'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as int),
      );

Map<String, dynamic> _$PassedToJson<T>(
  Passed<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'x': toJsonT(instance.x),
      'm': instance.m,
      'byName': instance.byName,
    };

Swapped<T, U> _$SwappedFromJson<T, U>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
  U Function(Object? json) fromJsonU,
) =>
    Swapped<T, U>(
      fromJsonU(json['x']),
      fromJsonT(json['t']),
    )
      ..m = _$nullableGenericFromJson(json['m'], fromJsonT)
      ..byName = (json['byName'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, fromJsonT(e)),
      );

Map<String, dynamic> _$SwappedToJson<T, U>(
  Swapped<T, U> instance,
  Object? Function(T value) toJsonT,
  Object? Function(U value) toJsonU,
) =>
    <String, dynamic>{
      'x': toJsonU(instance.x),
      'm': _$nullableGenericToJson(instance.m, toJsonT),
      'byName': instance.byName?.map((k, e) => MapEntry(k, toJsonT(e))),
      't': toJsonT(instance.t),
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

Nested<T> _$NestedFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    Nested<T>(
      (json['x'] as List<dynamic>).map(fromJsonT).toList(),
    );

Map<String, dynamic> _$NestedToJson<T>(
  Nested<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'x': instance.x.map(toJsonT).toList(),
    };

Plain _$PlainFromJson(Map<String, dynamic> json) => Plain(
      (json['x'] as List<dynamic>)
          .map((e) => DateTime.parse(e as String))
          .toList(),
    )
      ..m = json['m'] == null ? null : Uri.parse(json['m'] as String)
      ..byName = (json['byName'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, Uri.parse(e as String)),
      );

Map<String, dynamic> _$PlainToJson(Plain instance) => <String, dynamic>{
      'x': instance.x.map((e) => e.toIso8601String()).toList(),
      'm': instance.m?.toString(),
      'byName': instance.byName?.map((k, e) => MapEntry(k, e.toString())),
    };
