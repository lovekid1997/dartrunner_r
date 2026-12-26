// The header.
// Second line.

// ignore_for_file: type=lint, unused_element

// The preamble.

part of 'defaults.dart';

// Part: defaults.json_serializable.g.part
// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Defaults _$DefaultsFromJson(Map json) => Defaults.make(
  (json['one_two'] as num).toInt(),
  $enumDecodeNullable(_$ModeEnumMap, json['mode']),
  json['child'] == null ? null : Child.fromJson(json['child'] as Map),
);

const _$DefaultsFieldMap = <String, String>{
  'oneTwo': 'one_two',
  'mode': 'mode',
  'child': 'child',
};

abstract final class _$DefaultsJsonKeys {
  static const String oneTwo = 'one_two';
  static const String mode = 'mode';
  static const String child = 'child';
}

Map<String, dynamic> _$DefaultsToJson(Defaults instance) => <String, dynamic>{
  'one_two': instance.oneTwo,
  'mode': ?_$ModeEnumMap[instance.mode],
  'child': ?instance.child?.toJson(),
};

const _$DefaultsJsonSchema = {
  r'$schema': 'https://json-schema.org/draft/2020-12/schema',
  'type': 'object',
  'properties': {
    'one_two': {'type': 'integer'},
    'mode': {'type': 'object'},
    'child': {r'$ref': r'#/$defs/Child'},
  },
  'required': ['one_two', 'mode', 'child'],
  r'$defs': {
    'Child': {'type': 'object', 'properties': {}},
  },
};

const _$ModeEnumMap = {Mode.fastMode: 'fastMode', Mode.slowMode: 'slowMode'};

Child _$ChildFromJson(Map json) => Child.make((json['id'] as num).toInt());

const _$ChildFieldMap = <String, String>{'id': 'id'};

abstract final class _$ChildJsonKeys {
  static const String id = 'id';
}

Map<String, dynamic> _$ChildToJson(Child instance) => <String, dynamic>{
  'id': instance.id,
};

const _$ChildJsonSchema = {
  r'$schema': 'https://json-schema.org/draft/2020-12/schema',
  'type': 'object',
  'properties': {
    'id': {'type': 'integer'},
  },
  'required': ['id'],
};

Generic<T> _$GenericFromJson<T>(Map json, T Function(Object? json) fromJsonT) =>
    Generic<T>.make(fromJsonT(json['value']));

const _$GenericFieldMap = <String, String>{'value': 'value'};

abstract final class _$GenericJsonKeys {
  static const String value = 'value';
}

Map<String, dynamic> _$GenericToJson<T>(
  Generic<T> instance,
  Object? Function(T value) toJsonT,
) => <String, dynamic>{'value': toJsonT(instance.value)};

const _$GenericJsonSchema = {
  r'$schema': 'https://json-schema.org/draft/2020-12/schema',
  'type': 'object',
  'properties': {
    'value': {'type': 'object'},
  },
  'required': ['value'],
};

Overridden _$OverriddenFromJson(Map<String, dynamic> json) => Overridden(
  (json['oneTwo'] as num).toInt(),
  json['child'] == null
      ? null
      : Child.fromJson(json['child'] as Map<String, dynamic>),
);

abstract final class _$OverriddenJsonKeys {
  static const String oneTwo = 'oneTwo';
  static const String child = 'child';
}

Map<String, dynamic> _$OverriddenToJson(Overridden instance) =>
    <String, dynamic>{'oneTwo': instance.oneTwo, 'child': instance.child};

const _$OverriddenJsonSchema = {
  r'$schema': 'https://json-schema.org/draft/2020-12/schema',
  'type': 'object',
  'properties': {
    'oneTwo': {'type': 'integer'},
    'child': {r'$ref': r'#/$defs/Child'},
  },
  'required': ['oneTwo', 'child'],
  r'$defs': {
    'Child': {'type': 'object', 'properties': {}},
  },
};
