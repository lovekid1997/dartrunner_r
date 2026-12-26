// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schema.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Schema _$SchemaFromJson(Map<String, dynamic> json) {
  $checkKeys(json, requiredKeys: const ['needed']);
  return Schema(
      id: (json['id'] as num).toInt(),
      count: (json['count'] as num?)?.toInt() ?? 3,
      ratio: (json['ratio'] as num?)?.toDouble() ?? 1,
      name: json['name'] as String? ?? 'it\'s \$5',
      flag: json['flag'] as bool? ?? true,
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const [],
      color: $enumDecodeNullable(_$ColorEnumMap, json['color']) ?? Color.red,
      next: json['next'] == null
          ? null
          : Schema.fromJson(json['next'] as Map<String, dynamic>),
      leaf: Leaf.fromJson(json['leaf'] as Map<String, dynamic>),
      leaves: (json['leaves'] as List<dynamic>?)
          ?.map((e) => Leaf.fromJson(e as Map<String, dynamic>))
          .toList(),
      byName: (json['byName'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(
          k,
          (e as List<dynamic>)
              .map(
                (e) =>
                    e == null ? null : Leaf.fromJson(e as Map<String, dynamic>),
              )
              .toList(),
        ),
      ),
    )
    ..later = (json['renamed'] as num?)?.toInt() ?? 4
    ..wrongDefault = (json['wrongDefault'] as num?)?.toDouble() ?? 4
    ..needed = json['needed'] as String?
    ..hidden = json['hidden'] as String?
    ..big = json['big'] == null ? null : BigInt.parse(json['big'] as String)
    ..number = json['number'] as num?
    ..when = json['when'] == null
        ? null
        : DateTime.parse(json['when'] as String)
    ..link = json['link'] == null ? null : Uri.parse(json['link'] as String)
    ..duration = json['duration'] == null
        ? null
        : Duration(microseconds: (json['duration'] as num).toInt())
    ..object = json['object']
    ..anything = json['anything']
    ..numbers = (json['numbers'] as List<dynamic>)
        .map((e) => (e as num).toInt())
        .toSet()
    ..record = _$recordConvertNullable(
      json['record'],
      ($jsonValue) =>
          (($jsonValue[r'$1'] as num).toInt(), $jsonValue[r'$2'] as String),
    )
    ..plain = json['plain'] == null
        ? null
        : Plain.fromJson(json['plain'] as Map<String, dynamic>)
    ..again = json['again'] == null
        ? null
        : Plain.fromJson(json['again'] as Map<String, dynamic>);
}

Map<String, dynamic> _$SchemaToJson(Schema instance) => <String, dynamic>{
  'id': instance.id,
  'count': instance.count,
  'ratio': instance.ratio,
  'name': instance.name,
  'flag': instance.flag,
  'tags': instance.tags,
  'color': _$ColorEnumMap[instance.color]!,
  'next': instance.next,
  'leaf': instance.leaf,
  'leaves': instance.leaves,
  'byName': instance.byName,
  'shown': instance.shown,
  'renamed': instance.later,
  'wrongDefault': instance.wrongDefault,
  'needed': instance.needed,
  'big': instance.big?.toString(),
  'number': instance.number,
  'when': instance.when?.toIso8601String(),
  'link': instance.link?.toString(),
  'duration': instance.duration?.inMicroseconds,
  'object': instance.object,
  'anything': instance.anything,
  'numbers': instance.numbers.toList(),
  'record': instance.record == null
      ? null
      : <String, dynamic>{
          r'$1': instance.record!.$1,
          r'$2': instance.record!.$2,
        },
  'plain': instance.plain,
  'again': instance.again,
};

const _$SchemaJsonSchema = {
  r'$schema': 'https://json-schema.org/draft/2020-12/schema',
  'type': 'object',
  'properties': {
    'id': {
      'type': 'integer',
      'description': 'The id.\n\nWith `code`, and more\nlines.',
    },
    'count': {'type': 'integer', 'description': 'Block comment.', 'default': 3},
    'ratio': {
      'type': 'number',
      'description': 'More * stars\nand lines.',
      'default': 1.0,
    },
    'name': {'type': 'string', 'default': r"it's $5"},
    'flag': {'type': 'boolean', 'default': true},
    'tags': {
      'type': 'array',
      'items': {'type': 'string'},
      'default': [],
    },
    'color': {'type': 'object'},
    'next': {r'$ref': r'#/$defs/Schema'},
    'leaf': {r'$ref': r'#/$defs/Leaf'},
    'leaves': {
      'type': 'array',
      'items': {r'$ref': r'#/$defs/Leaf'},
    },
    'byName': {
      'type': 'object',
      'additionalProperties': {
        'type': 'array',
        'items': {r'$ref': r'#/$defs/Leaf'},
      },
    },
    'shown': {'type': 'string'},
    'renamed': {'type': 'integer', 'default': 4},
    'wrongDefault': {'type': 'number', 'default': null},
    'needed': {'type': 'string'},
    'big': {'type': 'integer'},
    'number': {'type': 'number'},
    'when': {'type': 'string', 'format': 'date-time'},
    'link': {'type': 'string', 'format': 'uri'},
    'duration': {r'$ref': r'#/$defs/Duration'},
    'object': {'type': 'object'},
    'anything': {'type': 'object'},
    'numbers': {
      'type': 'array',
      'items': {'type': 'integer'},
    },
    'record': {'type': 'object'},
    'plain': {r'$ref': r'#/$defs/Plain'},
    'again': {r'$ref': r'#/$defs/Plain'},
  },
  'required': ['id', 'leaf', 'shown', 'needed', 'anything'],
  r'$defs': {
    'Leaf': {
      'type': 'object',
      'properties': {
        'leaf_name': {'type': 'string', 'description': 'A name.'},
        'with_default': {'type': 'integer', 'default': 2},
        'self': {r'$ref': r'#/$defs/Leaf'},
        'up': {r'$ref': r'#/$defs/Schema'},
        '_private': {'type': 'integer'},
      },
      'required': ['leaf_name'],
    },
    'Duration': {'type': 'object', 'properties': {}},
    'Other': {'type': 'object', 'properties': {}},
    'Plain': {
      'type': 'object',
      'properties': {
        'a': {'type': 'integer'},
        'b': {'type': 'string', 'default': 'b'},
        'other': {r'$ref': r'#/$defs/Other'},
        'c': {'type': 'integer'},
        'd': {'type': 'integer'},
      },
      'required': ['a'],
    },
    'Schema': {
      'type': 'object',
      'properties': {
        'id': {
          'type': 'integer',
          'description': 'The id.\n\nWith `code`, and more\nlines.',
        },
        'count': {
          'type': 'integer',
          'description': 'Block comment.',
          'default': 3,
        },
        'ratio': {
          'type': 'number',
          'description': 'More * stars\nand lines.',
          'default': 1.0,
        },
        'name': {'type': 'string', 'default': r"it's $5"},
        'flag': {'type': 'boolean', 'default': true},
        'tags': {
          'type': 'array',
          'items': {'type': 'string'},
          'default': [],
        },
        'color': {'type': 'object'},
        'next': {r'$ref': r'#/$defs/Schema'},
        'leaf': {r'$ref': r'#/$defs/Leaf'},
        'leaves': {
          'type': 'array',
          'items': {r'$ref': r'#/$defs/Leaf'},
        },
        'byName': {
          'type': 'object',
          'additionalProperties': {
            'type': 'array',
            'items': {r'$ref': r'#/$defs/Leaf'},
          },
        },
        'shown': {'type': 'string'},
        'renamed': {'type': 'integer', 'default': 4},
        'wrongDefault': {'type': 'number', 'default': null},
        'needed': {'type': 'string'},
        'big': {'type': 'integer'},
        'number': {'type': 'number'},
        'when': {'type': 'string', 'format': 'date-time'},
        'link': {'type': 'string', 'format': 'uri'},
        'duration': {r'$ref': r'#/$defs/Duration'},
        'object': {'type': 'object'},
        'anything': {'type': 'object'},
        'numbers': {
          'type': 'array',
          'items': {'type': 'integer'},
        },
        'record': {'type': 'object'},
        'plain': {r'$ref': r'#/$defs/Plain'},
        'again': {r'$ref': r'#/$defs/Plain'},
      },
      'required': ['id', 'leaf', 'shown', 'needed', 'anything'],
    },
  },
};

const _$ColorEnumMap = {Color.red: 'red', Color.green: 'green'};

$Rec? _$recordConvertNullable<$Rec>(
  Object? value,
  $Rec Function(Map) convert,
) => value == null ? null : convert(value as Map<String, dynamic>);

Leaf _$LeafFromJson(Map<String, dynamic> json) => Leaf(
  json['leaf_name'] as String,
  withDefault: (json['with_default'] as num?)?.toInt() ?? 2,
  self: json['self'] == null
      ? null
      : Leaf.fromJson(json['self'] as Map<String, dynamic>),
  up: json['up'] == null
      ? null
      : Schema.fromJson(json['up'] as Map<String, dynamic>),
);

Map<String, dynamic> _$LeafToJson(Leaf instance) => <String, dynamic>{
  'leaf_name': instance.leafName,
  'with_default': instance.withDefault,
  'self': instance.self,
  'up': instance.up,
};

_Private<T> _$PrivateFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) => _Private<T>(
  fromJsonT(json['value']),
  (json['values'] as List<dynamic>?)?.map(fromJsonT).toList(),
);

Map<String, dynamic> _$PrivateToJson<T>(
  _Private<T> instance,
  Object? Function(T value) toJsonT,
) => <String, dynamic>{
  'value': toJsonT(instance.value),
  'values': instance.values?.map(toJsonT).toList(),
};

const _$_PrivateJsonSchema = {
  r'$schema': 'https://json-schema.org/draft/2020-12/schema',
  'type': 'object',
  'properties': {
    'value': {'type': 'object'},
    'values': {
      'type': 'array',
      'items': {'type': 'object'},
    },
  },
  'required': ['value', 'values'],
};
