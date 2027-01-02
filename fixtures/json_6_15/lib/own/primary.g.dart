// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'primary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Simple _$SimpleFromJson(Map<String, dynamic> json) => Simple(
  (json['x'] as num).toInt(),
  note: json['note'] as String?,
  z: (json['zz'] as num?)?.toInt() ?? 3,
);

Map<String, dynamic> _$SimpleToJson(Simple instance) => <String, dynamic>{
  'x': instance.x,
  'note': instance.note,
  'zz': instance.z,
};

Mixed _$MixedFromJson(Map<String, dynamic> json) => Mixed(
  (json['b'] as num).toInt(),
  a: (json['a'] as List<dynamic>)
      .map((e) => Point.fromJson(e as Map<String, dynamic>))
      .toList(),
  level: $enumDecodeNullable(_$LevelEnumMap, json['level']) ?? Level.high,
)..late1 = (json['late1'] as num?)?.toInt() ?? 7;

Map<String, dynamic> _$MixedToJson(Mixed instance) => <String, dynamic>{
  'b': instance.b,
  'a': instance.a.map((e) => e.toJson()).toList(),
  'level': _$LevelEnumMap[instance.level]!,
  'late1': instance.late1,
};

const _$LevelEnumMap = {Level.low: 'low', Level.high: 'unused'};

Child _$ChildFromJson(Map<String, dynamic> json) => Child(
  (json['id'] as num).toInt(),
  (json['k'] as num).toInt(),
  note: json['remark'] as String?,
  flag: json['flag'] as bool? ?? false,
);

Map<String, dynamic> _$ChildToJson(Child instance) => <String, dynamic>{
  'id': instance.id,
  'remark': instance.note,
  'flag': instance.flag,
  'k': instance.k,
};

Forwarded _$ForwardedFromJson(Map<String, dynamic> json) =>
    Forwarded((json['k'] as num).toInt(), (json['id'] as num).toInt())
      ..flag = json['flag'] as bool;

Map<String, dynamic> _$ForwardedToJson(Forwarded instance) => <String, dynamic>{
  'id': instance.id,
  'flag': instance.flag,
  'shown': instance.shown,
  'k': instance.k,
};

Overrides _$OverridesFromJson(Map<String, dynamic> json) =>
    Overrides((json['id'] as num).toInt(), note: json['own'] as String?)
      ..flag = json['flag'] as bool;

Map<String, dynamic> _$OverridesToJson(Overrides instance) => <String, dynamic>{
  'id': instance.id,
  'flag': instance.flag,
  'own': instance.note,
};

Plain _$PlainFromJson(Map<String, dynamic> json) => Plain(
  (json['id'] as num).toInt(),
  (json['k'] as num).toInt(),
  note: json['remark'] as String?,
)..flag = json['flag'] as bool;

Map<String, dynamic> _$PlainToJson(Plain instance) => <String, dynamic>{
  'id': instance.id,
  'remark': instance.note,
  'flag': instance.flag,
  'k': instance.k,
};

Constant _$ConstantFromJson(Map<String, dynamic> json) => Constant(
  (json['a'] as num).toInt(),
  (json['b'] as num?)?.toInt() ?? 1,
  (json['c'] as List<dynamic>?)?.map((e) => (e as num).toInt()).toList() ??
      const [1, 2],
);

Map<String, dynamic> _$ConstantToJson(Constant instance) => <String, dynamic>{
  'a': instance.a,
  'b': instance.b,
  'c': instance.c,
};

Other _$OtherFromJson(Map<String, dynamic> json) =>
    Other.make((json['a'] as num).toInt());

Map<String, dynamic> _$OtherToJson(Other instance) => <String, dynamic>{
  'a': instance.a,
};

Assigned _$AssignedFromJson(Map<String, dynamic> json) => Assigned(
  (json['a'] as num).toInt(),
  b: (json['b'] as num?)?.toInt(),
  c: DateTime.parse(json['see'] as String),
);

Map<String, dynamic> _$AssignedToJson(Assigned instance) => <String, dynamic>{
  'a': instance.a,
  'b': instance.b,
  'see': instance.c.toIso8601String(),
};

Box<T, S> _$BoxFromJson<T, S extends num>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
  S Function(Object? json) fromJsonS,
) => Box<T, S>(
  fromJsonT(json['value']),
  _$nullableGenericFromJson(json['size'], fromJsonS),
  all: (json['all'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, fromJsonT(e)),
  ),
);

Map<String, dynamic> _$BoxToJson<T, S extends num>(
  Box<T, S> instance,
  Object? Function(T value) toJsonT,
  Object? Function(S value) toJsonS,
) => <String, dynamic>{
  'value': toJsonT(instance.value),
  'size': _$nullableGenericToJson(instance.size, toJsonS),
  'all': instance.all?.map((k, e) => MapEntry(k, toJsonT(e))),
};

T? _$nullableGenericFromJson<T>(
  Object? input,
  T Function(Object? json) fromJson,
) => input == null ? null : fromJson(input);

Object? _$nullableGenericToJson<T>(
  T? input,
  Object? Function(T value) toJson,
) => input == null ? null : toJson(input);

Checked _$CheckedFromJson(Map<String, dynamic> json) => $checkedCreate(
  'Checked',
  json,
  ($checkedConvert) {
    final val = Checked(
      $checkedConvert('first_value', (v) => (v as num).toInt()),
      someUri: $checkedConvert(
        'some_uri',
        (v) => v == null ? null : Uri.parse(v as String),
      ),
      aRecord: $checkedConvert(
        'a_record',
        (v) =>
            _$recordConvertNullable(
              v,
              ($jsonValue) => (
                ($jsonValue[r'$1'] as num).toInt(),
                $jsonValue[r'$2'] as String,
              ),
            ) ??
            (1, 'a'),
      ),
    );
    return val;
  },
  fieldKeyMap: const {
    'firstValue': 'first_value',
    'someUri': 'some_uri',
    'aRecord': 'a_record',
  },
);

Map<String, dynamic> _$CheckedToJson(Checked instance) => <String, dynamic>{
  'first_value': instance.firstValue,
  'some_uri': instance.someUri?.toString(),
  'a_record': <String, dynamic>{
    r'$1': instance.aRecord.$1,
    r'$2': instance.aRecord.$2,
  },
};

$Rec? _$recordConvertNullable<$Rec>(
  Object? value,
  $Rec Function(Map) convert,
) => value == null ? null : convert(value as Map<String, dynamic>);

Options _$OptionsFromJson(Map json) {
  $checkKeys(
    json,
    allowedKeys: const ['a', 'level', 'time', 'hidden'],
    requiredKeys: const ['a'],
    disallowNullValues: const ['a'],
  );
  return Options(
    (json['a'] as num).toInt(),
    level: $enumDecodeNullable(
      _$LevelEnumMap,
      json['level'],
      unknownValue: Level.low,
    ),
    time: _read((json['time'] as num?)?.toInt()),
  );
}

const _$OptionsFieldMap = <String, String>{
  'a': 'a',
  'hidden': 'hidden',
  'level': 'level',
  'time': 'time',
};

// ignore: unused_element
abstract class _$OptionsPerFieldToJson {
  // ignore: unused_element
  static Object? a(int instance) => instance;
  // ignore: unused_element
  static Object? hidden(int? instance) => instance;
  // ignore: unused_element
  static Object? level(Level? instance) => _$LevelEnumMap[instance];
  // ignore: unused_element
  static Object? time(Duration? instance) => _write(instance);
}

Map<String, dynamic> _$OptionsToJson(Options instance) => <String, dynamic>{
  'a': instance.a,
  'hidden': instance.hidden,
  'level': _$LevelEnumMap[instance.level],
  'time': _write(instance.time),
};

Schema _$SchemaFromJson(Map<String, dynamic> json) => Schema(
  (json['count'] as num).toInt(),
  name: json['name'] as String? ?? 'a',
  level: $enumDecodeNullable(_$LevelEnumMap, json['level']) ?? Level.low,
);

Map<String, dynamic> _$SchemaToJson(Schema instance) => <String, dynamic>{
  'count': instance.count,
  'name': instance.name,
  'level': _$LevelEnumMap[instance.level]!,
};

const _$SchemaJsonSchema = {
  r'$schema': 'https://json-schema.org/draft/2020-12/schema',
  'type': 'object',
  'properties': {
    'count': {'type': 'integer', 'description': 'How many.'},
    'name': {'type': 'string', 'default': 'a'},
    'level': {
      'enum': ['low', 'unused'],
      'default': 'low',
    },
  },
  'required': ['count'],
};

UsesEnums _$UsesEnumsFromJson(Map<String, dynamic> json) => UsesEnums(
  $enumDecode(_$CodedEnumMap, json['coded']),
  $enumDecodeNullable(_$TextsEnumMap, json['texts']),
  (json['byCode'] as Map<String, dynamic>).map(
    (k, e) =>
        MapEntry($enumDecode(_$CodedEnumMap, int.parse(k)), (e as num).toInt()),
  ),
);

Map<String, dynamic> _$UsesEnumsToJson(UsesEnums instance) => <String, dynamic>{
  'coded': _$CodedEnumMap[instance.coded]!,
  'texts': _$TextsEnumMap[instance.texts],
  'byCode': instance.byCode.map(
    (k, e) => MapEntry(_$CodedEnumMap[k]!.toString(), e),
  ),
};

const _$CodedEnumMap = {Coded.one: 1, Coded.two: 2};

const _$TextsEnumMap = {Texts.a: 'A', Texts.b: 'z'};

Inferred _$InferredFromJson(Map<String, dynamic> json) =>
    Inferred(json['a'], b: (json['b'] as num?)?.toInt() ?? 1, c: json['c']);

Map<String, dynamic> _$InferredToJson(Inferred instance) => <String, dynamic>{
  'a': instance.a,
  'b': instance.b,
  'c': instance.c,
};

Empty _$EmptyFromJson(Map<String, dynamic> json) => Empty();

Nested _$NestedFromJson(Map<String, dynamic> json) => Nested(
  Simple.fromJson(json['simple'] as Map<String, dynamic>),
  (json['children'] as List<dynamic>?)
      ?.map((e) => Child.fromJson(e as Map<String, dynamic>))
      .toList(),
  json['box'] == null
      ? null
      : Box<int, double>.fromJson(json['box'] as Map<String, dynamic>),
);

Map<String, dynamic> _$NestedToJson(Nested instance) => <String, dynamic>{
  'simple': instance.simple,
  'children': instance.children,
  'box': instance.box,
};
