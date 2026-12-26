// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nulls.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Sparse _$SparseFromJson(Map<String, dynamic> json) =>
    Sparse(
        (json['a'] as num?)?.toInt(),
        $enumDecodeNullable(_$LevelEnumMap, json['level']),
        json['when'] == null ? null : DateTime.parse(json['when'] as String),
        (json['items'] as List<dynamic>?)
            ?.map((e) => e == null ? null : DateTime.parse(e as String))
            .toList(),
        json['nested'] == null
            ? null
            : Sparse.fromJson(json['nested'] as Map<String, dynamic>),
        $enumDecode(_$CodedEnumMap, json['coded']),
      )
      ..upper = _$JsonConverterFromJson<String, String>(
        json['upper'],
        const Upper().fromJson,
      )
      ..lower = const Lower().fromJson(json['lower'] as String?)
      ..notNull = const Lower().fromJson(json['notNull'] as String?)
      ..text = _fromText(json['text'] as String?)
      ..kept = json['kept'] as String?
      ..links = (json['links'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e == null ? null : Uri.parse(e as String)),
      )
      ..duration = json['duration'] == null
          ? null
          : Duration(microseconds: (json['duration'] as num).toInt())
      ..anything = json['anything'];

Map<String, dynamic> _$SparseToJson(Sparse instance) => <String, dynamic>{
  'a': ?instance.a,
  'level': ?_$LevelEnumMap[instance.level],
  'when': ?instance.when?.toIso8601String(),
  'items': ?instance.items?.map((e) => e?.toIso8601String()).toList(),
  'nested': ?instance.nested,
  'coded': ?_$CodedEnumMap[instance.coded],
  'upper': ?_$JsonConverterToJson<String, String>(
    instance.upper,
    const Upper().toJson,
  ),
  'lower': ?_$JsonConverterToJson<String?, String>(
    instance.lower,
    const Lower().toJson,
  ),
  'notNull': ?const Lower().toJson(instance.notNull),
  'text': ?_toText(instance.text),
  'kept': instance.kept,
  'links': ?instance.links?.map((k, e) => MapEntry(k, e?.toString())),
  'duration': ?instance.duration?.inMicroseconds,
  'anything': ?instance.anything,
};

const _$LevelEnumMap = {Level.low: 'low', Level.high: 'high'};

const _$CodedEnumMap = {Coded.a: null, Coded.b: 2};

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);

Accessor _$AccessorFromJson(Map<String, dynamic> json) => Accessor()
  ..value = const Upper().fromJson(json['value'] as String)
  ..plain = const Lower().fromJson(json['plain'] as String?);

Map<String, dynamic> _$AccessorToJson(Accessor instance) => <String, dynamic>{
  'value': const Upper().toJson(instance.value),
  'plain': const Lower().toJson(instance.plain),
};
