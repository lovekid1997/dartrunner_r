// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'enums.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Enums _$EnumsFromJson(Map<String, dynamic> json) => Enums(
      $enumDecode(_$PlainEnumMap, json['plain']),
      $enumDecodeNullable(_$PlainEnumMap, json['maybePlain']),
      $enumDecode(_$ValuesEnumMap, json['values']),
      $enumDecode(_$LoudEnumMap, json['loud']),
      $enumDecode(_$SoftEnumMap, json['soft']),
      $enumDecodeNullable(_$CodedEnumMap, json['coded']),
      $enumDecode(_$LabeledEnumMap, json['labeled']),
      $enumDecode(_$PlainEnumMap, json['fallback'], unknownValue: Plain.two),
      $enumDecodeNullable(_$PlainEnumMap, json['nothing'],
          unknownValue: JsonKey.nullForUndefinedEnumValue),
      $enumDecodeNullable(_$PlainEnumMap, json['preset']) ?? Plain.two,
      $enumDecodeNullable(_$PlainEnumMap, json['both'],
              unknownValue: Plain.two) ??
          Plain.one,
      (json['many'] as List<dynamic>)
          .map((e) => $enumDecode(_$PlainEnumMap, e, unknownValue: Plain.one))
          .toList(),
      (json['set'] as List<dynamic>)
          .map((e) =>
              $enumDecode(_$ValuesEnumMap, e, unknownValue: Values.fourth))
          .toSet(),
    );

Map<String, dynamic> _$EnumsToJson(Enums instance) {
  final val = <String, dynamic>{
    'plain': _$PlainEnumMap[instance.plain]!,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('maybePlain', _$PlainEnumMap[instance.maybePlain]);
  writeNotNull('values', _$ValuesEnumMap[instance.values]);
  val['loud'] = _$LoudEnumMap[instance.loud]!;
  val['soft'] = _$SoftEnumMap[instance.soft]!;
  writeNotNull('coded', _$CodedEnumMap[instance.coded]);
  writeNotNull('labeled', _$LabeledEnumMap[instance.labeled]);
  val['fallback'] = _$PlainEnumMap[instance.fallback]!;
  writeNotNull('nothing', _$PlainEnumMap[instance.nothing]);
  val['preset'] = _$PlainEnumMap[instance.preset]!;
  writeNotNull('both', _$PlainEnumMap[instance.both]);
  val['many'] = instance.many.map((e) => _$PlainEnumMap[e]!).toList();
  val['set'] = instance.set.map((e) => _$ValuesEnumMap[e]).toList();
  return val;
}

const _$PlainEnumMap = {
  Plain.one: 'one',
  Plain.two: 'two',
};

const _$ValuesEnumMap = {
  Values.first: 'first-value',
  Values.second: 2,
  Values.third: null,
  Values.fourth: 'fourth',
  Values.fifth: r"it's $5",
};

const _$LoudEnumMap = {
  Loud.oneTwo: 'ONE_TWO',
  Loud.ThreeFour: 'THREE_FOUR',
};

const _$SoftEnumMap = {
  Soft.oneTwo: 'one-two',
  Soft.three: 'three',
};

const _$CodedEnumMap = {
  Coded.a: 1,
  Coded.b: 2,
  Coded.c: 30,
};

const _$LabeledEnumMap = {
  Labeled.a: 'A',
  Labeled.b: null,
};

const _$UnusedEnumMap = {
  Unused.oneTwo: 'OneTwo',
};
