// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'defaults.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Conditional _$ConditionalFromJson(Map<String, dynamic> json) => Conditional(
  a: (json['a'] as num?)?.toInt() ?? (flag ? 1 : 2),
  b: json['b'] as String? ?? (flag ? 'x?y:z' : 'w'),
  c: json['c'] as String? ?? 'a ? b : c',
  d:
      (json['d'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ) ??
      const {'k': flag ? 1 : 2},
  e: (json['e'] as num?)?.toInt() ?? (flag ? 1 : 2) + 1,
);

Map<String, dynamic> _$ConditionalToJson(Conditional instance) =>
    <String, dynamic>{
      'a': instance.a,
      'b': instance.b,
      'c': instance.c,
      'd': instance.d,
      'e': instance.e,
    };

Records _$RecordsFromJson(Map<String, dynamic> json) =>
    Records(
        one:
            _$recordConvertNullable(
              json['one'],
              ($jsonValue) => (($jsonValue[r'$1'] as num).toInt(),),
            ) ??
            const (1,),
        list:
            (json['list'] as List<dynamic>?)
                ?.map(
                  (e) => _$recordConvert(
                    e,
                    ($jsonValue) => ($jsonValue[r'$1'] as String,),
                  ),
                )
                .toList() ??
            const [('a',)],
        two:
            _$recordConvertNullable(
              json['two'],
              ($jsonValue) => (
                ($jsonValue[r'$1'] as num).toInt(),
                $jsonValue[r'$2'] as String,
              ),
            ) ??
            const (1, 'b'),
        kept:
            (json['kept'] as List<dynamic>?)
                ?.map((e) => (e as num).toInt())
                .toList() ??
            const [1],
        nested:
            _$recordConvertNullable(
              json['nested'],
              ($jsonValue) => (
                name: _$recordConvert(
                  $jsonValue['name'],
                  ($jsonValue) => (($jsonValue[r'$1'] as num).toInt(),),
                ),
                other: $jsonValue['other'] as bool,
              ),
            ) ??
            const (name: (2,), other: true),
      )
      ..fromKey =
          _$recordConvertNullable(
            json['fromKey'],
            ($jsonValue) => (($jsonValue[r'$1'] as num).toInt(),),
          ) ??
          (3,)
      ..both =
          _$recordConvertNullable(
            json['both'],
            ($jsonValue) => (
              ($jsonValue[r'$1'] as num).toInt(),
              name: $jsonValue['name'] as String,
            ),
          ) ??
          (4, name: 'n')
      ..optional = _$recordConvertNullable(
        json['optional'],
        ($jsonValue) => (($jsonValue[r'$1'] as num).toInt(),),
      )
      ..empty = ()
      ..maybeEmpty = json['maybeEmpty'] == null ? null : ();

Map<String, dynamic> _$RecordsToJson(Records instance) => <String, dynamic>{
  'one': <String, dynamic>{r'$1': instance.one.$1},
  'list': instance.list.map((e) => <String, dynamic>{r'$1': e.$1}).toList(),
  'two': <String, dynamic>{r'$1': instance.two.$1, r'$2': instance.two.$2},
  'kept': instance.kept,
  'nested': <String, dynamic>{
    'name': <String, dynamic>{r'$1': instance.nested.name.$1},
    'other': instance.nested.other,
  },
  'fromKey': instance.fromKey == null
      ? null
      : <String, dynamic>{r'$1': instance.fromKey!.$1},
  'both': instance.both == null
      ? null
      : <String, dynamic>{
          r'$1': instance.both!.$1,
          'name': instance.both!.name,
        },
  'optional': instance.optional == null
      ? null
      : <String, dynamic>{r'$1': instance.optional!.$1},
  'empty': <String, dynamic>{},
  'maybeEmpty': instance.maybeEmpty == null ? null : <String, dynamic>{},
};

$Rec? _$recordConvertNullable<$Rec>(
  Object? value,
  $Rec Function(Map) convert,
) => value == null ? null : convert(value as Map<String, dynamic>);

$Rec _$recordConvert<$Rec>(Object? value, $Rec Function(Map) convert) =>
    convert(value as Map<String, dynamic>);

MapDefault _$MapDefaultFromJson(Map<String, dynamic> json) => MapDefault()
  ..numbers =
      (json['numbers'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(int.parse(k), e as String),
      ) ??
      {1: 'a', 2: 'b'};

Map<String, dynamic> _$MapDefaultToJson(MapDefault instance) =>
    <String, dynamic>{
      'numbers': instance.numbers.map((k, e) => MapEntry(k.toString(), e)),
    };
