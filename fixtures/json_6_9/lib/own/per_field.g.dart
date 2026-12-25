// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'per_field.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PerField _$PerFieldFromJson(Map<String, dynamic> json) => PerField(
      (json['a'] as num).toInt(),
      json['b'] as String?,
      $enumDecodeNullable(_$SizeEnumMap, json['size']),
      (json['skipped'] as num).toInt(),
      (json['dates'] as List<dynamic>)
          .map((e) => e == null ? null : DateTime.parse(e as String))
          .toList(),
    );

// ignore: unused_element
abstract class _$PerFieldPerFieldToJson {
  // ignore: unused_element
  static Object? a(int instance) => instance;
  // ignore: unused_element
  static Object? b(String? instance) => instance;
  // ignore: unused_element
  static Object? size(Size? instance) => _$SizeEnumMap[instance];
  // ignore: unused_element
  static Object? dates(List<DateTime?> instance) =>
      instance.map((e) => e?.toIso8601String()).toList();
}

Map<String, dynamic> _$PerFieldToJson(PerField instance) => <String, dynamic>{
      'a': instance.a,
      if (instance.b case final value?) 'b': value,
      if (_$SizeEnumMap[instance.size] case final value?) 'size': value,
      'dates': instance.dates.map((e) => e?.toIso8601String()).toList(),
    };

const _$SizeEnumMap = {
  Size.small: 'small',
  Size.large: 'large',
};

GenericPerField<T> _$GenericPerFieldFromJson<T extends Object>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    GenericPerField<T>(
      fromJsonT(json['value']),
      _$nullableGenericFromJson(json['maybe'], fromJsonT),
    );

// ignore: unused_element
abstract class _$GenericPerFieldPerFieldToJson {
  // ignore: unused_element
  static Object? value<T extends Object>(
    T instance,
    Object? Function(T value) toJsonT,
  ) =>
      toJsonT(instance);
  // ignore: unused_element
  static Object? maybe<T extends Object>(
    T? instance,
    Object? Function(T value) toJsonT,
  ) =>
      _$nullableGenericToJson(instance, toJsonT);
}

Map<String, dynamic> _$GenericPerFieldToJson<T extends Object>(
  GenericPerField<T> instance,
  Object? Function(T value) toJsonT,
) =>
    <String, dynamic>{
      'value': toJsonT(instance.value),
      'maybe': _$nullableGenericToJson(instance.maybe, toJsonT),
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

Included _$IncludedFromJson(Map<String, dynamic> json) => Included()
  .._secret = (json['_secret'] as num?)?.toInt()
  .._readOnly = (json['_readOnly'] as num?)?.toInt()
  ..read = (json['read'] as num?)?.toInt();

Map<String, dynamic> _$IncludedToJson(Included instance) => <String, dynamic>{
      '_secret': instance._secret,
      '_readOnly': instance._readOnly,
      'computed': instance.computed,
      'fixed': instance.fixed,
    };

const _$IndexedEnumMap = {
  Indexed.x: 0,
  Indexed.y: 1,
};
