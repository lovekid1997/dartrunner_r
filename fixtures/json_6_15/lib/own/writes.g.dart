// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'writes.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Named<T, U> _$NamedFromJson<T, U extends Object>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
  U Function(Object? json) fromJsonU,
) => Named<T, U>(
  (json['Object'] as num).toInt(),
  fromJsonT(json['value']),
  fromJsonU(json['other']),
  json['any'],
);

// ignore: unused_element
abstract class _$NamedPerFieldToJson {
  // ignore: unused_element
  static dynamic Object<T, U extends Object>(
    int instance,
    dynamic Function(T value) toJsonT,
    dynamic Function(U value) toJsonU,
  ) => instance;
  // ignore: unused_element
  static dynamic value<T, U extends Object>(
    T instance,
    dynamic Function(T value) toJsonT,
    dynamic Function(U value) toJsonU,
  ) => toJsonT(instance);
  // ignore: unused_element
  static dynamic other<T, U extends Object>(
    U instance,
    dynamic Function(T value) toJsonT,
    dynamic Function(U value) toJsonU,
  ) => toJsonU(instance);
  // ignore: unused_element
  static dynamic any<T, U extends Object>(
    dynamic instance,
    dynamic Function(T value) toJsonT,
    dynamic Function(U value) toJsonU,
  ) => instance;
}

Map<String, dynamic> _$NamedToJson<T, U extends Object>(
  Named<T, U> instance,
  Object? Function(T value) toJsonT,
  Object? Function(U value) toJsonU,
) => <String, dynamic>{
  'Object': instance.Object,
  'value': ?toJsonT(instance.value),
  'other': toJsonU(instance.other),
  'any': ?instance.any,
};

Hidden _$HiddenFromJson(Map<String, dynamic> json) =>
    Hidden((json['Object'] as num).toInt(), json['any'])
      ..rest = json['rest'] as num?;

// ignore: unused_element
abstract class _$HiddenPerFieldToJson {
  // ignore: unused_element
  static dynamic Object(int instance) => instance;
  // ignore: unused_element
  static dynamic any(dynamic instance) => instance;
  // ignore: unused_element
  static dynamic rest(num? instance) => instance;
}

Map<String, dynamic> _$HiddenToJson(Hidden instance) => <String, dynamic>{
  'Object': instance.Object,
  'any': instance.any,
  'rest': instance.rest,
};

Fields _$FieldsFromJson(Map<String, dynamic> json) => Fields(
  _$recordConvertNullable(
    json['record'],
    ($jsonValue) =>
        (($jsonValue[r'$1'] as num).toInt(), $jsonValue[r'$2'] as String),
  ),
);

// ignore: unused_element
abstract class _$FieldsPerFieldToJson {
  // ignore: unused_element
  static Object? record((int, String)? instance) => instance == null
      ? null
      : <String, dynamic>{r'$1': instance.$1, r'$2': instance.$2};
}

Map<String, dynamic> _$FieldsToJson(Fields instance) => <String, dynamic>{
  'record': instance.record == null
      ? null
      : <String, dynamic>{
          r'$1': instance.record!.$1,
          r'$2': instance.record!.$2,
        },
};

$Rec? _$recordConvertNullable<$Rec>(
  Object? value,
  $Rec Function(Map) convert,
) => value == null ? null : convert(value as Map<String, dynamic>);

Patch<T> _$PatchFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) =>
    Patch<T>(
        !json.containsKey('value') ? null : (json['value'] as num?)?.toInt(),
        !json.containsKey('item') ? null : fromJsonT(json['item']),
        !json.containsKey('list')
            ? null
            : (json['list'] as List<dynamic>?)
                  ?.map((e) => (e as num).toInt())
                  .toList(),
      )
      ..wrapped = !json.containsKey('wrapped')
          ? null
          : Value.fromJson(json['wrapped'] as String?);

Map<String, dynamic> _$PatchToJson<T>(
  Patch<T> instance,
  Object? Function(T value) toJsonT,
) => <String, dynamic>{
  if (instance.value case final $value?) 'value': $value,
  if (instance.item case final $value?) 'item': toJsonT($value),
  if (instance.list case final $value?) 'list': $value,
  if (instance.wrapped case final $value?) 'wrapped': $value,
};
