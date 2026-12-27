// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'convert.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Converted _$ConvertedFromJson(Map<String, dynamic> json) =>
    Converted(
        fromParameter: json['fromParameter'] == null
            ? 1
            : same((json['fromParameter'] as num).toInt()),
        a: json['a'] == null ? 0 : read(json['a'] as String),
      )
      ..generic = same(json['generic'] as List<int>)
      ..other = (json['other'] as num).toInt()
      ..parsed = json['parsed'] == null
          ? 3
          : parse(json['parsed'] as String) ?? 3
      ..parsedOrNull = json['parsedOrNull'] == null
          ? 4
          : parse(json['parsedOrNull'] as String)
      ..nullable = json['nullable'] == null
          ? null
          : read(json['nullable'] as String)
      ..accepted = plain((json['accepted'] as num?)?.toInt())
      ..hidden = (json['hidden'] as num?)?.toInt();

Map<String, dynamic> _$ConvertedToJson(Converted instance) => <String, dynamic>{
  'fromParameter': same(instance.fromParameter),
  'a': write(instance.a),
  'generic': same(instance.generic),
  'other': anything(instance.other),
  'parsed': instance.parsed,
  'parsedOrNull': instance.parsedOrNull,
  'nullable': instance.nullable,
  'accepted': instance.accepted,
  'hidden': ?same(instance.hidden),
};
