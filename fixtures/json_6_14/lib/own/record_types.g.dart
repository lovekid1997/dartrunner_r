// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'record_types.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Records _$RecordsFromJson(Map<String, dynamic> json) => Records(
  _$recordConvertNullable(
    json['pair'],
    ($jsonValue) =>
        (($jsonValue[r'$1'] as num).toInt(), $jsonValue[r'$2'] as String?),
  ),
  _$recordConvertNullable(
    json['named'],
    ($jsonValue) => (
      a: ($jsonValue['a'] as num).toInt(),
      b: ($jsonValue['b'] as List<dynamic>).map((e) => e as String).toList(),
    ),
  ),
  _$recordConvertNullable(
    json['single'],
    ($jsonValue) => (($jsonValue[r'$1'] as num).toInt(),),
  ),
);

Map<String, dynamic> _$RecordsToJson(Records instance) => <String, dynamic>{
  'pair': instance.pair == null
      ? null
      : <String, dynamic>{r'$1': instance.pair!.$1, r'$2': instance.pair!.$2},
  'named': instance.named == null
      ? null
      : <String, dynamic>{'a': instance.named!.a, 'b': instance.named!.b},
  'single': instance.single == null
      ? null
      : <String, dynamic>{r'$1': instance.single!.$1},
};

$Rec? _$recordConvertNullable<$Rec>(
  Object? value,
  $Rec Function(Map) convert,
) => value == null ? null : convert(value as Map<String, dynamic>);
