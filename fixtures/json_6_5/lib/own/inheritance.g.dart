// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inheritance.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Child _$ChildFromJson(Map<String, dynamic> json) => Child(
      json['own'] as int,
      json['shape'] as String,
      id: json['id'] as String,
      first: json['first'] as int? ?? 4,
    )..mixed = json['mixed'] as int;

Map<String, dynamic> _$ChildToJson(Child instance) => <String, dynamic>{
      'first': instance.first,
      'id': instance.id,
      'mixed': instance.mixed,
      'own': instance.own,
      'shape': instance.shape,
    };

Accessors _$AccessorsFromJson(Map<String, dynamic> json) => Accessors()
  ..value = json['value'] as int
  ..later = json['later'] as int
  ..deferred = json['deferred'] as String;

Map<String, dynamic> _$AccessorsToJson(Accessors instance) => <String, dynamic>{
      'value': instance.value,
      'later': instance.later,
      'deferred': instance.deferred,
    };

Map<String, dynamic> _$AllGettersToJson(AllGetters instance) =>
    <String, dynamic>{
      'b': instance.b,
      'a': instance.a,
      'c': instance.c,
      'hashCode': instance.hashCode,
    };
