// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schema.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

const _$SchemaJsonSchema = {
  r'$schema': 'https://json-schema.org/draft/2020-12/schema',
  'type': 'object',
  'properties': {
    'color': {
      'enum': ['red', 'green'],
      'default': 'green',
    },
    'level': {
      'enum': [1, null],
      'default': null,
    },
    'ratio': {'type': 'number', 'default': 1.0},
    'amount': {'type': 'number', 'default': 2},
    'fraction': {'type': 'number', 'default': 0.5},
    'tags': {
      'type': 'array',
      'items': {'type': 'string'},
      'default': ['a'],
    },
    'colors': {
      'type': 'array',
      'items': {
        'enum': ['red', 'green'],
      },
      'default': ['red'],
    },
    'counts': {
      'type': 'object',
      'additionalProperties': {'type': 'integer'},
      'default': {'a': 1},
    },
    'byColor': {
      'type': 'object',
      'additionalProperties': {'type': 'integer'},
      'default': {'red': 2},
    },
    'anything': {'type': 'object', 'default': 3},
    'object': {'type': 'object', 'default': 'o'},
    'nothing': {'type': 'integer'},
    'records': {'type': 'object'},
    'callback': {'type': 'object'},
    'nested': {
      'type': 'array',
      'items': {
        'type': 'array',
        'items': {'type': 'integer'},
      },
      'default': [
        [1],
      ],
    },
    '_asked': {'type': 'integer'},
    'child': {r'$ref': r'#/$defs/Child'},
    'self': {r'$ref': '#'},
  },
  r'$defs': {
    'Child': {
      'type': 'object',
      'properties': {
        'color': {
          'enum': ['red', 'green'],
        },
        'next': {r'$ref': r'#/$defs/Child'},
      },
      'required': ['color'],
    },
  },
};
