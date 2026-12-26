// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'v4_records.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_R _$RFromJson(Map<String, dynamic> json) => _R(
  one:
      _$recordConvertNullable(
        json['one'],
        ($jsonValue) => (($jsonValue[r'$1'] as num).toInt(),),
      ) ??
      const (1,),
  two:
      _$recordConvertNullable(
        json['two'],
        ($jsonValue) =>
            (($jsonValue[r'$1'] as num).toInt(), $jsonValue[r'$2'] as String),
      ) ??
      const (1, 'a'),
  named:
      _$recordConvertNullable(
        json['named'],
        ($jsonValue) => (
          a: ($jsonValue['a'] as num).toInt(),
          b: ($jsonValue['b'] as List<dynamic>)
              .map((e) => (e as num).toInt())
              .toList(),
        ),
      ) ??
      const (a: 1, b: const <int>[1]),
  withConst:
      _$recordConvertNullable(
        json['withConst'],
        ($jsonValue) => (
          ($jsonValue[r'$1'] as num).toInt(),
          ($jsonValue[r'$2'] as num).toInt(),
        ),
      ) ??
      const (1, 2),
  list:
      (json['list'] as List<dynamic>?)
          ?.map(
            (e) => _$recordConvert(
              e,
              ($jsonValue) => (($jsonValue[r'$1'] as num).toInt(),),
            ),
          )
          .toList() ??
      const [(1,), (2,)],
  map:
      (json['map'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(
          k,
          _$recordConvert(
            e,
            ($jsonValue) => (x: ($jsonValue['x'] as num).toInt()),
          ),
        ),
      ) ??
      const {'k': (x: 1)},
  gone: (json['gone'] as num?)?.toInt(),
);

Map<String, dynamic> _$RToJson(_R instance) => <String, dynamic>{
  'one': <String, dynamic>{r'$1': instance.one.$1},
  'two': <String, dynamic>{r'$1': instance.two.$1, r'$2': instance.two.$2},
  'named': <String, dynamic>{'a': instance.named.a, 'b': instance.named.b},
  'withConst': <String, dynamic>{
    r'$1': instance.withConst.$1,
    r'$2': instance.withConst.$2,
  },
  'list': instance.list.map((e) => <String, dynamic>{r'$1': e.$1}).toList(),
  'map': instance.map.map((k, e) => MapEntry(k, <String, dynamic>{'x': e.x})),
  'gone': instance.gone,
};

$Rec? _$recordConvertNullable<$Rec>(
  Object? value,
  $Rec Function(Map) convert,
) => value == null ? null : convert(value as Map<String, dynamic>);

$Rec _$recordConvert<$Rec>(Object? value, $Rec Function(Map) convert) =>
    convert(value as Map<String, dynamic>);
