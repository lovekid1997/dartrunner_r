// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'json_keys.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Keyed _$KeyedFromJson(Map<String, dynamic> json) => Keyed(
      (json['some_value'] as num).toInt(),
      (json[r'$other'] as num?)?.toInt(),
    );

abstract final class _$KeyedJsonKeys {
  static const String someValue = 'some_value';
  static const String other = r'$other';
}

Map<String, dynamic> _$KeyedToJson(Keyed instance) => <String, dynamic>{
      'some_value': instance.someValue,
      r'$other': instance.other,
    };
