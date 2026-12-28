// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'class_constants.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ClassConstants _$ClassConstantsFromJson(Map<String, dynamic> json) =>
    ClassConstants(
      (json['renamed'] as num?)?.toInt() ?? 3,
      (json['of the class'] as num).toInt(),
      ClassConstants.converter.fromJson((json['c'] as num).toInt()),
      (json['other'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ClassConstantsToJson(ClassConstants instance) =>
    <String, dynamic>{
      'renamed': instance.a,
      'of the class': instance.b,
      'c': ClassConstants.converter.toJson(instance.c),
      'other': instance.d,
      'e': instance.e,
      'got': instance.f,
    };

Inherits _$InheritsFromJson(Map<String, dynamic> json) => Inherits(
      (json['of the library'] as num).toInt(),
    );

Map<String, dynamic> _$InheritsToJson(Inherits instance) => <String, dynamic>{
      'of the library': instance.own,
    };

const _$OwnValuesEnumMap = {
  OwnValues.one: '1',
  OwnValues.two: '2',
};
