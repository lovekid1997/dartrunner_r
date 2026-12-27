// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'enums.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Enums _$EnumsFromJson(Map<String, dynamic> json) =>
    Enums(
        $enumDecode(_$NamedEnumMap, json['named']),
        $enumDecodeNullable(_$WithNullEnumMap, json['withNull']) ??
            WithNull.nothing,
        fallback: json.containsKey('fallback')
            ? ($enumDecodeNullable(_$WithNullEnumMap, json['fallback']) ??
                  WithNull.nothing)
            : WithNull.something,
      )
      ..optional = $enumDecodeNullable(_$WithNullEnumMap, json['optional'])
      ..nullableFallback =
          $enumDecodeNullable(_$WithNullEnumMap, json['nullableFallback']) ??
          WithNull.something
      ..numbers = (json['numbers'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(
          $enumDecode(_$NumbersEnumMap, int.parse(k)),
          (e as num).toInt(),
        ),
      )
      ..mixed = (json['mixed'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(
          $enumDecode(_$MixedEnumMap, int.tryParse(k) ?? k),
          (e as num).toInt(),
        ),
      )
      ..orNull = (json['orNull'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(
          $enumDecodeNullable(_$NumberOrNullEnumMap, int.parse(k)) ??
              NumberOrNull.none,
          (e as num).toInt(),
        ),
      )
      ..strings = (json['strings'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(
          $enumDecodeNullable(_$WithNullEnumMap, k) ?? WithNull.nothing,
          (e as num).toInt(),
        ),
      )
      ..values = (json['values'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(
          k,
          $enumDecode(_$NumbersEnumMap, e, unknownValue: Numbers.one),
        ),
      )
      ..deep = (json['deep'] as List<dynamic>)
          .map(
            (e) => (e as Map<String, dynamic>).map(
              (k, e) => MapEntry(
                k,
                $enumDecode(_$NumbersEnumMap, e, unknownValue: Numbers.two),
              ),
            ),
          )
          .toList()
      ..both = (json['both'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(
          $enumDecode(_$NumbersEnumMap, int.parse(k)),
          $enumDecodeNullable(
            _$NumbersEnumMap,
            e,
            unknownValue: JsonKey.nullForUndefinedEnumValue,
          ),
        ),
      );

Map<String, dynamic> _$EnumsToJson(Enums instance) => <String, dynamic>{
  'named': _$NamedEnumMap[instance.named]!,
  'withNull': _$WithNullEnumMap[instance.withNull],
  'fallback': _$WithNullEnumMap[instance.fallback],
  'optional': _$WithNullEnumMap[instance.optional],
  'nullableFallback': _$WithNullEnumMap[instance.nullableFallback],
  'numbers': instance.numbers.map(
    (k, e) => MapEntry(_$NumbersEnumMap[k]!.toString(), e),
  ),
  'mixed': instance.mixed?.map(
    (k, e) => MapEntry(_$MixedEnumMap[k]!.toString(), e),
  ),
  'orNull': instance.orNull.map(
    (k, e) => MapEntry(_$NumberOrNullEnumMap[k].toString(), e),
  ),
  'strings': instance.strings.map((k, e) => MapEntry(_$WithNullEnumMap[k], e)),
  'values': instance.values.map((k, e) => MapEntry(k, _$NumbersEnumMap[e]!)),
  'deep': instance.deep
      .map((e) => e.map((k, e) => MapEntry(k, _$NumbersEnumMap[e]!)))
      .toList(),
  'both': instance.both.map(
    (k, e) => MapEntry(_$NumbersEnumMap[k]!.toString(), _$NumbersEnumMap[e]),
  ),
};

const _$NamedEnumMap = {Named.first: 'first', Named.second: 'second'};

const _$WithNullEnumMap = {WithNull.nothing: null, WithNull.something: 's'};

const _$NumbersEnumMap = {Numbers.one: 1, Numbers.two: 2};

const _$MixedEnumMap = {Mixed.one: 1, Mixed.two: 'two'};

const _$NumberOrNullEnumMap = {NumberOrNull.one: 1, NumberOrNull.none: null};

AnyEnumKeys _$AnyEnumKeysFromJson(Map json) => AnyEnumKeys()
  ..numbers = (json['numbers'] as Map).map(
    (k, e) => MapEntry(
      $enumDecode(_$NumbersEnumMap, int.parse(k as String)),
      (e as num).toInt(),
    ),
  )
  ..mixed = (json['mixed'] as Map).map(
    (k, e) => MapEntry(
      $enumDecode(_$MixedEnumMap, int.tryParse(k as String) ?? k as String),
      (e as num).toInt(),
    ),
  );

Map<String, dynamic> _$AnyEnumKeysToJson(AnyEnumKeys instance) =>
    <String, dynamic>{
      'numbers': instance.numbers.map(
        (k, e) => MapEntry(_$NumbersEnumMap[k]!.toString(), e),
      ),
      'mixed': instance.mixed.map(
        (k, e) => MapEntry(_$MixedEnumMap[k]!.toString(), e),
      ),
    };
