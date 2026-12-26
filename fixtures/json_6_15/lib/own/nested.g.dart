// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nested.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Nested _$NestedFromJson(Map<String, dynamic> json) =>
    Nested(
        Code.fromJson(json['code'] as String),
        Holder<int>.fromJson(
          (json['holder'] as List<dynamic>)
              .map((e) => (e as num).toInt())
              .toList(),
          (value) => (value as num).toInt(),
        ),
        Twin<String, int>.fromJson(
          Map<String, int>.from(json['twin'] as Map),
          (value) => value as String,
          (value) => (value as num).toInt(),
        ),
      )
      ..maybeCode = json['maybeCode'] == null
          ? null
          : Code.fromJson(json['maybeCode'] as String)
      ..meters = (json['meters'] as num).toDouble() as Meters
      ..maybeMeters = (json['maybeMeters'] as num?)?.toDouble() as Meters?
      ..count = (json['count'] as num).toInt() as Count;

Map<String, dynamic> _$NestedToJson(Nested instance) => <String, dynamic>{
  'code': instance.code.toJson(),
  'holder': instance.holder.toJson((value) => value),
  'twin': instance.twin.toJson((value) => value, (value) => value),
  'maybeCode': instance.maybeCode?.toJson(),
  'meters': instance.meters,
  'maybeMeters': instance.maybeMeters,
  'count': instance.count,
};

Deep _$DeepFromJson(Map<String, dynamic> json) =>
    Deep(Concrete.fromJson(json['concrete'] as Map<String, dynamic>))
      ..mixed = json['mixed'] == null
          ? null
          : Mixed.fromJson(json['mixed'] as Map<String, dynamic>);

Map<String, dynamic> _$DeepToJson(Deep instance) => <String, dynamic>{
  'concrete': instance.concrete.toJson(),
  'mixed': instance.mixed?.toJson(),
};
