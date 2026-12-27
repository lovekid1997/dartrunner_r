// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hierarchy.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Page _$PageFromJson(Map<String, dynamic> json) => Page(
  json['base_title'] as String,
  (json['count'] as num).toInt(),
  (json['size'] as num).toInt(),
);

Map<String, dynamic> _$PageToJson(Page instance) => <String, dynamic>{
  'base_title': instance.title,
  'count': ?instance.count,
  'size': instance.size,
};

Kept _$KeptFromJson(Map<String, dynamic> json) => Kept();

Map<String, dynamic> _$KeptToJson(Kept instance) => <String, dynamic>{};
