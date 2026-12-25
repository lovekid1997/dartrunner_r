// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'records.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Item _$ItemFromJson(Map<String, dynamic> json) => Item(
      (json['id'] as num).toInt(),
    );

Map<String, dynamic> _$ItemToJson(Item instance) => <String, dynamic>{
      'id': instance.id,
    };

Records _$RecordsFromJson(Map<String, dynamic> json) => Records(
      (),
      _$recordConvert(
        json['one'],
        ($jsonValue) => (($jsonValue[r'$1'] as num).toInt(),),
      ),
      _$recordConvert(
        json['two'],
        ($jsonValue) => (
          ($jsonValue[r'$1'] as num).toInt(),
          ($jsonValue[r'$2'] as num?)?.toDouble(),
        ),
      ),
      _$recordConvert(
        json['pair'],
        ($jsonValue) => (
          ($jsonValue[r'$1'] as num).toInt(),
          $jsonValue[r'$2'] as String?,
        ),
      ),
      _$recordConvert(
        json['named'],
        ($jsonValue) => (
          a: $jsonValue['a'] as String,
          b: ($jsonValue['b'] as num).toInt(),
        ),
      ),
      _$recordConvertNullable(
        json['mixed'],
        ($jsonValue) => (
          DateTime.parse($jsonValue[r'$1'] as String),
          item: $jsonValue['item'] == null
              ? null
              : Item.fromJson($jsonValue['item'] as Map<String, dynamic>),
          side: $enumDecode(_$SideEnumMap, $jsonValue['side']),
        ),
      ),
      (json['list'] as List<dynamic>)
          .map((e) => _$recordConvert(
                e,
                ($jsonValue) => (
                  ($jsonValue[r'$1'] as num).toInt(),
                  ($jsonValue[r'$2'] as num).toInt(),
                ),
              ))
          .toList(),
      (json['map'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(
            k,
            _$recordConvertNullable(
              e,
              ($jsonValue) => (
                Duration(microseconds: ($jsonValue[r'$1'] as num).toInt()),
                $jsonValue[r'$2'] == null
                    ? null
                    : Uri.parse($jsonValue[r'$2'] as String),
              ),
            )),
      ),
      _$recordConvert(
        json['nested'],
        ($jsonValue) => (
          _$recordConvert(
            $jsonValue[r'$1'],
            ($jsonValue) => (
              ($jsonValue[r'$1'] as num).toInt(),
              ($jsonValue[r'$2'] as num).toInt(),
            ),
          ),
          inner: ($jsonValue['inner'] as List<dynamic>)
              .map((e) => _$recordConvertNullable(
                    e,
                    ($jsonValue) => ($jsonValue[r'$1'] as String,),
                  ))
              .toList(),
        ),
      ),
    );

Map<String, dynamic> _$RecordsToJson(Records instance) => <String, dynamic>{
      'empty': <String, dynamic>{},
      'one': <String, dynamic>{
        r'$1': instance.one.$1,
      },
      'two': <String, dynamic>{
        r'$1': instance.two.$1,
        r'$2': instance.two.$2,
      },
      'pair': <String, dynamic>{
        r'$1': instance.pair.$1,
        r'$2': instance.pair.$2,
      },
      'named': <String, dynamic>{
        'a': instance.named.a,
        'b': instance.named.b,
      },
      'mixed': instance.mixed == null
          ? null
          : <String, dynamic>{
              r'$1': instance.mixed!.$1.toIso8601String(),
              'item': instance.mixed!.item,
              'side': _$SideEnumMap[instance.mixed!.side]!,
            },
      'list': instance.list
          .map((e) => <String, dynamic>{
                r'$1': e.$1,
                r'$2': e.$2,
              })
          .toList(),
      'map': instance.map.map((k, e) => MapEntry(
          k,
          e == null
              ? null
              : <String, dynamic>{
                  r'$1': e!.$1.inMicroseconds,
                  r'$2': e!.$2?.toString(),
                })),
      'nested': <String, dynamic>{
        r'$1': <String, dynamic>{
          r'$1': instance.nested.$1.$1,
          r'$2': instance.nested.$1.$2,
        },
        'inner': instance.nested.inner
            .map((e) => e == null
                ? null
                : <String, dynamic>{
                    r'$1': e!.$1,
                  })
            .toList(),
      },
    };

$Rec _$recordConvert<$Rec>(
  Object? value,
  $Rec Function(Map) convert,
) =>
    convert(value as Map<String, dynamic>);

const _$SideEnumMap = {
  Side.left: 'left',
  Side.right: 'right',
};

$Rec? _$recordConvertNullable<$Rec>(
  Object? value,
  $Rec Function(Map) convert,
) =>
    value == null ? null : convert(value as Map<String, dynamic>);

AnyRecords _$AnyRecordsFromJson(Map json) => AnyRecords(
      _$recordConvertAny(
        json['pair'],
        ($jsonValue) => (
          ($jsonValue[r'$1'] as num).toInt(),
          $jsonValue[r'$2'] as String,
        ),
      ),
      _$recordConvertAnyNullable(
        json['maybe'],
        ($jsonValue) => (flag: $jsonValue['flag'] as bool,),
      ),
      _$recordConvertAnyNullable(
        json['other'],
        ($jsonValue) => ($jsonValue[r'$1'] as num,),
      ),
    );

Map<String, dynamic> _$AnyRecordsToJson(AnyRecords instance) =>
    <String, dynamic>{
      'pair': <String, dynamic>{
        r'$1': instance.pair.$1,
        r'$2': instance.pair.$2,
      },
      if (instance.maybe == null
              ? null
              : <String, dynamic>{
                  'flag': instance.maybe!.flag,
                }
          case final value?)
        'maybe': value,
      if (instance.other == null
              ? null
              : <String, dynamic>{
                  r'$1': instance.other!.$1,
                }
          case final value?)
        'other': value,
    };

$Rec _$recordConvertAny<$Rec>(
  Object? value,
  $Rec Function(Map) convert,
) =>
    convert(value as Map);

$Rec? _$recordConvertAnyNullable<$Rec>(
  Object? value,
  $Rec Function(Map) convert,
) =>
    value == null ? null : convert(value as Map);
