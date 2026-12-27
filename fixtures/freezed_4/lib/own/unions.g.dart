// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'unions.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Circle _$CircleFromJson(Map<String, dynamic> json) => Circle(
  (json['radius'] as num).toDouble(),
  color: $enumDecodeNullable(_$ColorEnumMap, json['color']),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$CircleToJson(Circle instance) => <String, dynamic>{
  'radius': instance.radius,
  'color': _$ColorEnumMap[instance.color],
  'runtimeType': instance.$type,
};

const _$ColorEnumMap = {Color.red: 'red'};

_Square _$SquareFromJson(Map<String, dynamic> json) => _Square(
  (json['radius'] as num).toInt(),
  (json['width'] as num?)?.toInt(),
  json['runtimeType'] as String?,
);

Map<String, dynamic> _$SquareToJson(_Square instance) => <String, dynamic>{
  'radius': instance.radius,
  'width': instance.width,
  'runtimeType': instance.$type,
};

NoShape _$NoShapeFromJson(Map<String, dynamic> json) =>
    NoShape($type: json['runtimeType'] as String?);

Map<String, dynamic> _$NoShapeToJson(NoShape instance) => <String, dynamic>{
  'runtimeType': instance.$type,
};
