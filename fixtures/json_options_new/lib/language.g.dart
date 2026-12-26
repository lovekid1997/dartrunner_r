// The header.
// Second line.
// @dart=3.8

// ignore_for_file: type=lint, unused_element

// The preamble.

part of 'language.dart';

// Part: language.json_serializable.g.part
// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Language _$LanguageFromJson(Map json) => Language.make(
  DateTime.parse(json['first_date'] as String),
  nested: Nested.fromJson(json['nested'] as Map),
  dates:
      (json['dates'] as List<dynamic>?)
          ?.map((e) => e == null ? null : DateTime.parse(e as String))
          .toList() ??
      const [],
);

const _$LanguageFieldMap = <String, String>{
  'firstDate': 'first_date',
  'nested': 'nested',
  'dates': 'dates',
};

abstract final class _$LanguageJsonKeys {
  static const String firstDate = 'first_date';
  static const String nested = 'nested';
  static const String dates = 'dates';
}

Map<String, dynamic> _$LanguageToJson(Language instance) => <String, dynamic>{
  'first_date': instance.firstDate.toUtc().toIso8601String(),
  'nested': instance.nested.toJson(),
  'dates': instance.dates.map((e) => e?.toUtc().toIso8601String()).toList(),
};

const _$LanguageJsonSchema = {
  r'$schema': 'https://json-schema.org/draft/2020-12/schema',
  'type': 'object',
  'properties': {
    'first_date': {
      'type': 'string',
      'format': 'date-time',
      'description': 'When.',
    },
    'nested': {r'$ref': r'#/$defs/Nested'},
    'dates': {
      'type': 'array',
      'items': {'type': 'string', 'format': 'date-time'},
      'default': [],
    },
  },
  'required': ['first_date', 'nested'],
  r'$defs': {
    'Nested': {'type': 'object', 'properties': {}},
  },
};

Nested _$NestedFromJson(Map json) =>
    Nested.make(longName: json['long_name'] as String?);

const _$NestedFieldMap = <String, String>{'longName': 'long_name'};

abstract final class _$NestedJsonKeys {
  static const String longName = 'long_name';
}

Map<String, dynamic> _$NestedToJson(Nested instance) => <String, dynamic>{
  'long_name': ?instance.longName,
};
