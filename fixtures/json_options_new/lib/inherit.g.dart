// The header.
// Second line.

// ignore_for_file: type=lint, unused_element

// The preamble.

part of 'inherit.dart';

// Part: inherit.json_serializable.g.part
// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

const _$NoCodeFieldMap = <String, String>{'a': 'a'};

abstract final class _$NoCodeJsonKeys {
  static const String a = 'a';
}

const _$NoCodeJsonSchema = {
  r'$schema': 'https://json-schema.org/draft/2020-12/schema',
  'type': 'object',
  'properties': {
    'a': {'type': 'integer'},
  },
  'required': ['a'],
};

const _$UsesFieldMap = <String, String>{'a': 'a'};

abstract final class _$UsesJsonKeys {
  static const String a = 'a';
}

const _$UsesJsonSchema = {
  r'$schema': 'https://json-schema.org/draft/2020-12/schema',
  'type': 'object',
  'properties': {
    'a': {r'$ref': r'#/$defs/NoCode'},
  },
  'required': ['a'],
  r'$defs': {
    'NoCode': {'type': 'object', 'properties': {}},
  },
};
