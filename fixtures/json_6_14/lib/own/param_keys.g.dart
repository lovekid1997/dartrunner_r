// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'param_keys.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Params _$ParamsFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('Params', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['d'], disallowNullValues: const ['d']);
  final val = Params(
    $checkedConvert('first', (v) => (v as num).toInt()),
    b: $checkedConvert('b', (v) => (v as num?)?.toInt() ?? 5),
    c: $checkedConvert('c-c', (v) => v as String?),
    kind: $checkedConvert(
      'kind',
      (v) =>
          $enumDecodeNullable(_$KindEnumMap, v, unknownValue: Kind.b) ?? Kind.a,
      readValue: _read,
    ),
    d: $checkedConvert('d', (v) => v as String?),
    e: $checkedConvert('e', (v) => v as String? ?? 'x'),
    both: $checkedConvert('from param', (v) => (v as num?)?.toInt() ?? 7),
  );
  return val;
}, fieldKeyMap: const {'a': 'first', 'c': 'c-c', 'both': 'from param'});

Map<String, dynamic> _$ParamsToJson(Params instance) => <String, dynamic>{
  'first': instance.a,
  'b': instance.b,
  'c-c': ?instance.c,
  'kind': _$KindEnumMap[instance.kind]!,
  'd': ?instance.d,
  'from param': instance.both,
};

const _$KindEnumMap = {Kind.a: 'a', Kind.b: 'b'};

Child _$ChildFromJson(Map<String, dynamic> json) =>
    Child(inherited: (json['up'] as num?)?.toInt() ?? 1);

Map<String, dynamic> _$ChildToJson(Child instance) => <String, dynamic>{
  'up': instance.inherited,
};

Other _$OtherFromJson(Map<String, dynamic> json) =>
    Other.other((json['yes'] as num).toInt());

Map<String, dynamic> _$OtherToJson(Other instance) => <String, dynamic>{
  'yes': instance.x,
};
