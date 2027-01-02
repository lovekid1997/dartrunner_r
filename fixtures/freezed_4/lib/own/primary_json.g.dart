// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'primary_json.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Item _$ItemFromJson(Map<String, dynamic> json) => Item(
  (json['id'] as num).toInt(),
  name: json['n'] as String?,
  level: $enumDecodeNullable(_$LevelEnumMap, json['level']) ?? Level.low,
);

Map<String, dynamic> _$ItemToJson(Item instance) => <String, dynamic>{
  'id': instance.id,
  'n': instance.name,
  'level': _$LevelEnumMap[instance.level]!,
};

const _$LevelEnumMap = {Level.low: 'l', Level.high: 'high'};

Added _$AddedFromJson(Map<String, dynamic> json) => Added(
  Item.fromJson(json['item'] as Map<String, dynamic>),
  by: json['by'] as String? ?? "you",
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$AddedToJson(Added instance) => <String, dynamic>{
  'by': instance.by,
  'item': instance.item,
  'runtimeType': instance.$type,
};

Removed _$RemovedFromJson(Map<String, dynamic> json) => Removed(
  (json['id'] as num).toInt(),
  at: json['at'] == null ? null : DateTime.parse(json['at'] as String),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$RemovedToJson(Removed instance) => <String, dynamic>{
  'at': instance.at?.toIso8601String(),
  'id': instance.id,
  'runtimeType': instance.$type,
};

_Order _$OrderFromJson(Map<String, dynamic> json) => _Order(
  Item.fromJson(json['item'] as Map<String, dynamic>),
  (json['others'] as List<dynamic>)
      .map((e) => Item.fromJson(e as Map<String, dynamic>))
      .toList(),
  level: $enumDecodeNullable(_$LevelEnumMap, json['level']) ?? Level.high,
);

Map<String, dynamic> _$OrderToJson(_Order instance) => <String, dynamic>{
  'item': instance.item,
  'others': instance.others,
  'level': _$LevelEnumMap[instance.level]!,
};
