// The header.
// Second line.

// ignore_for_file: type=lint, unused_element

// The preamble.

part of 'super_defaults.dart';

// Part: super_defaults.json_serializable.g.part
// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Derived _$DerivedFromJson(Map json) => Derived.make(
  a: (json['a'] as num).toDouble(),
  b: (json['b'] as num?)?.toInt() ?? 2,
);

const _$DerivedFieldMap = <String, String>{'a': 'a', 'b': 'b'};

abstract final class _$DerivedJsonKeys {
  static const String a = 'a';
  static const String b = 'b';
}

Map<String, dynamic> _$DerivedToJson(Derived instance) => <String, dynamic>{
  'a': instance.a,
  'b': instance.b,
};

const _$DerivedJsonSchema = {
  r'$schema': 'https://json-schema.org/draft/2020-12/schema',
  'type': 'object',
  'properties': {
    'a': {'type': 'number'},
    'b': {'type': 'integer', 'default': 2},
  },
  'required': ['a'],
};
