// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'basic.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Basic _$BasicFromJson(Map<String, dynamic> json) => Basic(
      json['name'] as String,
      json['age'] as int,
      (json['weight'] as num).toDouble(),
      json['amount'] as num,
      json['flag'] as bool,
      json['thing'] as Object,
      nickname: json['nickname'] as String?,
      height: json['height'] as int?,
      score: (json['score'] as num?)?.toDouble(),
      extra: json['extra'] as num?,
      maybe: json['maybe'] as bool?,
    )
      ..anything = json['anything']
      ..whatever = json['whatever'];

Map<String, dynamic> _$BasicToJson(Basic instance) => <String, dynamic>{
      'name': instance.name,
      'nickname': instance.nickname,
      'age': instance.age,
      'height': instance.height,
      'weight': instance.weight,
      'score': instance.score,
      'amount': instance.amount,
      'extra': instance.extra,
      'flag': instance.flag,
      'maybe': instance.maybe,
      'thing': instance.thing,
      'anything': instance.anything,
      'whatever': instance.whatever,
    };

Scalars _$ScalarsFromJson(Map<String, dynamic> json) => Scalars(
      BigInt.parse(json['big'] as String),
      json['maybeBig'] == null
          ? null
          : BigInt.parse(json['maybeBig'] as String),
      DateTime.parse(json['at'] as String),
      json['maybeAt'] == null
          ? null
          : DateTime.parse(json['maybeAt'] as String),
      Duration(microseconds: json['wait'] as int),
      json['maybeWait'] == null
          ? null
          : Duration(microseconds: json['maybeWait'] as int),
      Uri.parse(json['link'] as String),
      json['maybeLink'] == null ? null : Uri.parse(json['maybeLink'] as String),
    );

Map<String, dynamic> _$ScalarsToJson(Scalars instance) => <String, dynamic>{
      'big': instance.big.toString(),
      'maybeBig': instance.maybeBig?.toString(),
      'at': instance.at.toIso8601String(),
      'maybeAt': instance.maybeAt?.toIso8601String(),
      'wait': instance.wait.inMicroseconds,
      'maybeWait': instance.maybeWait?.inMicroseconds,
      'link': instance.link.toString(),
      'maybeLink': instance.maybeLink?.toString(),
    };

Empty _$EmptyFromJson(Map<String, dynamic> json) => Empty();

Map<String, dynamic> _$EmptyToJson(Empty instance) => <String, dynamic>{};

_Private _$PrivateFromJson(Map<String, dynamic> json) =>
    _Private()..value = json['value'] as int?;

Map<String, dynamic> _$PrivateToJson(_Private instance) => <String, dynamic>{
      'value': instance.value,
    };
